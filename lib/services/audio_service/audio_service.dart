import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class AudioService {
  final AudioRecorder _recorder = AudioRecorder();
  String? _currentPath;

  Future<void> startRecording() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      _currentPath =
          '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.wav';

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.wav,
          sampleRate: 16000,
          numChannels: 1,
          androidConfig: AndroidRecordConfig(
            audioSource: AndroidAudioSource.mic,
          ),
        ),
        path: _currentPath!,
      );
      debugPrint('🎙️ Recording started: $_currentPath');
    } catch (e) {
      debugPrint('❌ Recording Error: $e');
    }
  }

  Future<String?> stopRecording() async {
    try {
      final path = await _recorder.stop();
      debugPrint('✅ Recording stopped: $path');
      return path;
    } catch (e) {
      debugPrint('❌ Stop Error: $e');
      return null;
    }
  }

  Future<String?> transcribeWithGemini(String filePath) async {
    try {
      debugPrint('🤖 Sending to Gemini...');

      final audioBytes = await File(filePath).readAsBytes();
      final base64Audio = base64Encode(audioBytes);
      debugPrint('🎵 File size: ${audioBytes.length} bytes');

      final response = await http.post(
        Uri.parse(
            'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=AIzaSyCLRnc_gF7cbnAQ_5wo8ziHSLdBNddpaYg'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {
                  'inline_data': {
                    'mime_type': 'audio/wav',
                    'data': base64Audio,
                  }
                },
                {
                  'text':
                      'Transcribe the following audio accurately. If there is Urdu or English speech, write it down as text. Do not provide any conversational response, only the transcript.'
                }
              ]
            }
          ]
        }),
      );

      final json = jsonDecode(response.body);
      debugPrint('📝 Response: ${response.body}');

      final text =
          json['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? '';
      debugPrint('✅ Transcription: $text');
      return text;
    } catch (e) {
      debugPrint('❌ Gemini Error: $e');
      return null;
    }
  }

  void dispose() {
    _recorder.dispose();
  }
}

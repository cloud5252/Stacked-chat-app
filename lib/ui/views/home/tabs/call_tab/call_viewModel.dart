import 'package:stacked/stacked.dart';

enum CallType { incoming, outgoing, missed }

class CallModel {
  final String name;
  final String time;
  final CallType callType;
  final String? imageUrl;
  final String? subName;

  CallModel({
    required this.name,
    required this.time,
    required this.callType,
    this.imageUrl,
    this.subName,
  });
}

class CallViewModel extends BaseViewModel {
  List<CallModel> recentCalls = [
    CallModel(name: 'ZYRO FF', time: 'February 27, 9:47 PM', callType: CallType.outgoing),
    CallModel(name: 'Shahzaib Alim', time: 'February 18, 5:48 PM', callType: CallType.missed),
    CallModel(name: 'Net (2)', time: 'February 15, 9:59 PM', callType: CallType.outgoing),
    CallModel(name: '+92 319 7934652', time: 'January 18, 1:03 AM', callType: CallType.missed, subName: '~ majidsial110'),
    CallModel(name: 'Net (2)', time: 'January 17, 11:54 AM', callType: CallType.outgoing),
  ];

  void onNewCall() {}
}
import 'package:stacked/stacked.dart';

class CommunityViewModel extends BaseViewModel {
  List<Community> communities = [
    Community(
      name: 'Zahidnawaz',
      channels: [
        CommunityChannel(
          name: 'Announcements',
          lastMessage: 'You: Open TikTok to watch @U...',
          lastMessageTime: '1/22/26',
        ),
      ],
    ),
  ];

  void onNewCommunityTap() {}
  void onCommunityTap(Community community) {}
  void onChannelTap(CommunityChannel channel) {}
  void onViewAllTap(Community community) {}
}

class CommunityChannel {
  final String name;
  final String? lastMessage;
  final String? lastMessageTime;

  CommunityChannel({
    required this.name,
    this.lastMessage,
    this.lastMessageTime,
  });
}

class Community {
  final String name;
  final String? imageUrl;
  final List<CommunityChannel> channels;

  Community({
    required this.name,
    this.imageUrl,
    this.channels = const [],
  });
}

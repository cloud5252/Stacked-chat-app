import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/views/home/tabs/community_tab/community_view_model.dart';

class CommunityView extends StackedView<CommunityViewModel> {
  const CommunityView({super.key});

  @override
  Widget builder(
    BuildContext context,
    CommunityViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: backgroundDartMode,
      appBar: AppBar(
        backgroundColor: backgroundDartMode,
        elevation: 0,
        title: const Text(
          'Communities',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: viewModel.communities.length + 1,  
        itemBuilder: (context, index) {
           if (index == 0) {
            return Column(
              children: [
                ListTile(
                  leading: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A3942),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Stack(
                      children: [
                        const Center(
                          child:
                              Icon(Icons.group, color: Colors.white, size: 28),
                        ),
                        Positioned(
                          bottom: 4,
                          right: 4,
                          child: Container(
                            width: 18,
                            height: 18,
                            decoration: const BoxDecoration(
                              color: Color(0xFF00A884),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.add,
                                color: Colors.white, size: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                  title: const Text(
                    'New community',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w500),
                  ),
                  onTap: () => viewModel.onNewCommunityTap(),
                ),
                const Divider(color: Color(0xFF2A3942), thickness: 0.5),
              ],
            );
          }

           final community = viewModel
              .communities[index - 1]; 
          return Column(
            children: [
              ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 52,
                    height: 52,
                    color: const Color(0xFF2A3942),
                    child: community.imageUrl != null
                        ? Image.network(community.imageUrl!, fit: BoxFit.cover)
                        : const Icon(Icons.group,
                            color: Colors.white, size: 28),
                  ),
                ),
                title: Text(
                  community.name,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w500),
                ),
                onTap: () => viewModel.onCommunityTap(community),
              ),

               ...community.channels.map((channel) => Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Column(
                      children: [
                        const Divider(color: Color(0xFF2A3942), thickness: 0.5),
                        ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              width: 52,
                              height: 52,
                              color: const Color(0xFF00A884),
                              child: const Icon(Icons.campaign,
                                  color: Colors.white, size: 28),
                            ),
                          ),
                          title: Text(
                            channel.name,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text(
                            channel.lastMessage ?? '',
                            style: const TextStyle(
                                color: Colors.white60, fontSize: 13),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Text(
                            channel.lastMessageTime ?? '',
                            style: const TextStyle(
                                color: Colors.white60, fontSize: 12),
                          ),
                          onTap: () => viewModel.onChannelTap(channel),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 16, bottom: 8),
                          child: InkWell(
                            onTap: () => viewModel.onViewAllTap(community),
                            child: const Row(
                              children: [
                                Icon(Icons.chevron_right,
                                    color: Colors.white54, size: 20),
                                SizedBox(width: 4),
                                Text('View all',
                                    style: TextStyle(
                                        color: Colors.white54, fontSize: 14)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),

              const Divider(color: Color(0xFF2A3942), thickness: 0.5),
            ],
          );
        },
      ),
    );
  }

  @override
  CommunityViewModel viewModelBuilder(BuildContext context) =>
      CommunityViewModel();
}

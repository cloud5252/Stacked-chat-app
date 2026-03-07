import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/views/home/tabs/call_tab/call_view.dart';
import 'package:stacked_chat_4pp/ui/views/home/tabs/chatingUser_tab/chatingUser_view.dart';
import 'package:stacked_chat_4pp/ui/views/home/tabs/community_tab/community_view.dart';
import 'package:stacked_chat_4pp/ui/views/home/tabs/update_tab/update_view.dart';
import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    return Scaffold(
      backgroundColor: backgroundDartMode,
      body: IndexedStack(
        index: viewModel.currentIndex,
        children: const [
          ChatingUsersView(),
          UpdateView(),
          CommunityView(),
          CallView(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        indicatorColor: navigationIconbackgroundColor,
        elevation: 5,
        selectedIndex: viewModel.currentIndex,
        onDestinationSelected: viewModel.setIndex,
        backgroundColor: navigationBackgroundColor,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14);
          }
          return const TextStyle(color: Colors.white);
        }),
        destinations: const [
          NavigationDestination(
            icon: Icon(
              Icons.comment_outlined,
              color: Colors.white,
            ),
            selectedIcon: Icon(
              Icons.comment,
              color: Colors.white,
            ),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.lens_outlined,
              color: Colors.white,
            ),
            selectedIcon: Icon(
              Icons.circle_rounded,
              color: Colors.white,
            ),
            label: 'Updates',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.people_alt_outlined,
              color: Colors.white,
            ),
            selectedIcon: Icon(
              Icons.people,
              color: Colors.white,
            ),
            label: 'Communities',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.call_outlined,
              color: Colors.white,
            ),
            selectedIcon: Icon(
              Icons.call,
              color: Colors.white,
            ),
            label: 'Calls',
            enabled: true,
          ),
        ],
      ),
      floatingActionButton: viewModel.currentIndex == 0
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () => viewModel.onMetaAiTap(),
                  child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF0064E0),
                            Color(0xFF00C8FF),
                            Color(0xFFB000FF),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withValues(),
                            blurRadius: 8,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: IconButton(
                          onPressed: () => viewModel.navigateToMetaView(),
                          icon: const Icon(Icons.auto_awesome_outlined))),
                ),
                const SizedBox(height: 12),
                FloatingActionButton(
                  backgroundColor: floatingActionButton,
                  onPressed: () => viewModel.navigateToAddContact(),
                  child: const Icon(
                    Icons.add_comment,
                    color: Colors.white,
                  ),
                ),
              ],
            )
          : null,
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}

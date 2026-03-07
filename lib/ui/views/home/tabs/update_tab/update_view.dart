import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/models/chat_model/status_data.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/views/home/tabs/update_tab/common/status_tile.dart';
import 'package:stacked_chat_4pp/ui/views/home/tabs/update_tab/update_viewModel.dart';

class UpdateView extends StackedView<UpdateViewmodel> {
  const UpdateView({Key? key}) : super(key: key);

  @override
  Widget builder(
      BuildContext context, UpdateViewmodel viewModel, Widget? child) {
    return Scaffold(
      backgroundColor: backgroundDartMode,
      appBar: AppBar(
        title: const Text('Updates',
            style: TextStyle(color: Colors.white, fontSize: 22)),
        backgroundColor: backgroundDartMode,
        actions: [
          IconButton(
              icon: const Icon(Icons.search, color: Colors.white),
              onPressed: () {}),
          IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {}),
        ],
      ),
      body: ListView(
        // shrinkWrap: true,
        // physics: const NeverScrollableScrollPhysics(),
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Status',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
          ),
          StatusTile(
            isMyStatus: true,
            status: StatusData(
              id: 'my_id',
              userName: 'Add status',
              imageUrl: '',
              time: 'Disappears after 24 hours',
              isVerified: false,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text('Recent updates',
                style: TextStyle(color: Colors.grey, fontSize: 14)),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: viewModel.userStatuses.length,
            itemBuilder: (context, index) {
              final status = viewModel.userStatuses[index];
              return StatusTile(
                key: ValueKey(status.id),
                status: status,
              );
            },
          ),
        ],
      ),
      floatingActionButton: viewModel.currentIndex == 0
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {},
                  child: SizedBox(
                      width: 45,
                      height: 45,
                      child: IconButton(
                          onPressed: () {}, icon: const Icon(Icons.edit))),
                ),
                const SizedBox(height: 12),
                FloatingActionButton(
                  heroTag: 'updates_fab',
                  backgroundColor: const Color(0xFF25D366),
                  onPressed: () {},
                  child: const Icon(Icons.camera_alt, color: Colors.white),
                ),
              ],
            )
          : null,
    );
  }

  @override
  UpdateViewmodel viewModelBuilder(BuildContext context) => UpdateViewmodel();
}

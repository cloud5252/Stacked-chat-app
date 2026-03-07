import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/models/chat_model/status_data.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/views/home/tabs/update_tab/update_viewModel.dart';

class StatusTile extends ViewModelWidget<UpdateViewmodel> {
  final StatusData status;
  final bool isMyStatus;

  const StatusTile({
    Key? key,
    required this.status,
    this.isMyStatus = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, UpdateViewmodel viewModel) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: isMyStatus
              ? null
              : Border.all(color: const Color(0xFF25D366), width: 2),
        ),
        child: Stack(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundImage: status.imageUrl.isNotEmpty
                  ? NetworkImage(status.imageUrl)
                  : null,
              child: status.imageUrl.isEmpty
                  ? Icon(Icons.person, color: Colors.white70, size: 30)
                  : null,
            ),
            if (isMyStatus)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF25D366),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: const Icon(Icons.add, color: blackColor, size: 20),
                ),
              ),
          ],
        ),
      ),
      title: Row(
        children: [
          Text(
            status.userName,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w500),
          ),
          if (status.isVerified) ...[
            const SizedBox(width: 5),
            const Icon(Icons.verified, color: Colors.blue, size: 16),
          ],
        ],
      ),
      subtitle: Text(
        status.time,
        style: const TextStyle(color: Colors.grey),
      ),
      onTap: () => viewModel.onStatusTap(status.id),
    );
  }
}

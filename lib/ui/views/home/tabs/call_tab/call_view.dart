import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/views/home/tabs/call_tab/call_viewModel.dart';

class CallView extends StackedView<CallViewModel> {
  const CallView({super.key});

  @override
  Widget builder(
    BuildContext context,
    CallViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: backgroundDartMode,
      appBar: AppBar(
        backgroundColor: backgroundDartMode,
        elevation: 0,
        title: const Text(
          'Calls',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
              icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
              onPressed: () {}),
          IconButton(
              icon: const Icon(Icons.search, color: Colors.white),
              onPressed: () {}),
          IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {}),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          color: floatingActionButton,
          borderRadius: BorderRadius.circular(10),
        ),
        child: IconButton(
          icon: const Icon(Icons.add_call, color: Colors.black, size: 28),
          onPressed: () => viewModel.onNewCall(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildActionButton(Icons.phone_outlined, 'Call', () {}),
              _buildActionButton(
                  Icons.calendar_today_outlined, 'Schedule', () {}),
              _buildActionButton(Icons.dialpad, 'Keypad', () {}),
              _buildActionButton(Icons.favorite_border, 'Favorites', () {}),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Recent',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: viewModel.recentCalls.length,
            itemBuilder: (context, index) {
              final call = viewModel.recentCalls[index];
              return _buildCallTile(call);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: Color(0xFF2A3942),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildCallTile(CallModel call) {
    final bool isMissed = call.callType == CallType.missed;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: 26,
        backgroundColor: const Color(0xFF2A3942),
        backgroundImage:
            call.imageUrl != null ? NetworkImage(call.imageUrl!) : null,
        child: call.imageUrl == null
            ? const Icon(Icons.person, color: Colors.white)
            : null,
      ),
      title: Text(
        call.name,
        style: TextStyle(
          color: isMissed ? Colors.red : Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Row(
        children: [
          Icon(
            call.callType == CallType.outgoing
                ? Icons.call_made
                : Icons.call_received,
            size: 14,
            color: isMissed ? Colors.red : Colors.green,
          ),
          const SizedBox(width: 4),
          Text(
            call.time,
            style: const TextStyle(color: Colors.white54, fontSize: 13),
          ),
        ],
      ),
      trailing: const Icon(Icons.phone_outlined, color: Colors.white54),
    );
  }

  @override
  CallViewModel viewModelBuilder(BuildContext context) => CallViewModel();
}

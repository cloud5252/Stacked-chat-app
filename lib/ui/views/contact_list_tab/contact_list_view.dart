import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/models/UserModel.dart';
import 'package:stacked_chat_4pp/ui/common/app_colors.dart';
import 'package:stacked_chat_4pp/ui/common/ui_helpers.dart';
import 'package:stacked_chat_4pp/ui/views/contact_list_tab/comman/userTile.dart';
import 'package:stacked_chat_4pp/ui/views/contact_list_tab/contact_list_viewModel.dart';

class ContactView extends StackedView<ContactViewmodel> {
  const ContactView({Key? key}) : super(key: key);

  @override
  Widget builder(
      BuildContext context, ContactViewmodel viewModel, Widget? child) {
    return Scaffold(
      backgroundColor: backgroundDartMode,
      appBar: AppBar(
        backgroundColor: backgroundDartMode,
        foregroundColor: Colors.white,
        title: const Text('New Chats', style: TextStyle(color: Colors.white)),
        leading: IconButton(
            onPressed: () => viewModel.navigationPop(),
            icon: const Icon(
              Icons.arrow_back_ios_new,
            )),
        actions: [
          IconButton(
              onPressed: () => viewModel.logOut(),
              icon: const Icon(Icons.logout))
        ],
      ),
      body: GestureDetector(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: GestureDetector(
                onTap: () => viewModel.onSearchTap(),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF242C32),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: TextField(
                    focusNode: viewModel.searchFocusNode,
                    autofocus: false,
                    cursorColor: Colors.white,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'Ask Meta AI or Search',
                      hintStyle: TextStyle(color: whiteColor, fontSize: 16),
                      prefixIcon: Icon(Icons.search, color: whiteColor),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    onChanged: (value) => viewModel.onSearchChanged(value),
                  ),
                ),
              ),
            ),
            _buildOptionTile(
              icon: Icons.group,
              title: 'New Group',
              onTap: () => viewModel.navigateToNewGroup(),
            ),
            _buildOptionTile(
              icon: Icons.person_add,
              title: 'New Contact',
              onTap: () => viewModel.showDialog(),
              trailing: IconButton(
                icon: const Icon(Icons.qr_code_scanner_outlined,
                    size: 30, color: Colors.green),
                onPressed: () {},
              ),
            ),
            _buildOptionTile(
              icon: Icons.groups,
              title: 'New Community',
              onTap: () => viewModel.navigateToNewCommunity(),
            ),
            verticalSpaceMedium,
            const Padding(
              padding: EdgeInsets.all(10.0),
              child: Text(
                'Contacts on whatsapp',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            ),
            Expanded(child: geruserbuilder(viewModel))
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: floatingActionButton,
        onPressed: () {
          viewModel.showDialog();
        },
        child: const Icon(Icons.add_comment, color: whiteColor),
      ),
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.green,
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget geruserbuilder(ContactViewmodel viewModel) {
    if (viewModel.isBusy) {
      return const Center(child: CircularProgressIndicator());
    }

    final contacts = viewModel.filteredContacts;

    if (contacts.isEmpty) return const Center(child: Text("No Contacts Found"));

    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) =>
          builduserlistitem(contacts[index], context, viewModel),
    );
  }

  Widget builduserlistitem(
      Contact contact, BuildContext context, ContactViewmodel viewmodel) {
    return Usertile(
        text: contact.contactName ?? '0000',
        ontap: () => viewmodel.navigateToChat(contact));
  }

  @override
  ContactViewmodel viewModelBuilder(BuildContext context) => ContactViewmodel();
}

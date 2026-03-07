import 'package:stacked/stacked.dart';
import 'package:stacked_chat_4pp/models/chat_model/status_data.dart';

class UpdateViewmodel extends BaseViewModel implements Initialisable {
  List<StatusData> userStatuses = [];
  bool hasMyStatus = false;
  @override
  void initialise() async {
    setBusy(true);
    await loadStatuses();
    setBusy(false);
  }

  void onStatusTap(String statusId) {
    print("User clicked on status with ID: $statusId");
  }

  int currentIndex = 0;
  void setIndex(int index) {
    currentIndex = index;
    rebuildUi();
  }

  Future<void> loadStatuses() async {
    userStatuses = [
      StatusData(
          id: '1',
          userName: 'WhatsApp',
          imageUrl: 'https://placehold.co/100',
          time: 'Just now',
          isVerified: true),
      StatusData(
          id: '2',
          userName: 'Kashif Kok Bhatti',
          imageUrl: 'https://placehold.co/100',
          time: 'Yesterday',
          isVerified: false),
      StatusData(
          id: '3',
          userName: 'Zheer Mamo Data',
          imageUrl: 'https://placehold.co/100',
          time: 'Yesterday',
          isVerified: false),
      StatusData(
          id: '4',
          userName: 'Azhar',
          imageUrl: 'https://placehold.co/100',
          time: 'Yesterday',
          isVerified: false),
      StatusData(
          id: '5',
          userName: 'Sanwl Msi',
          imageUrl: 'https://placehold.co/100',
          time: 'Yesterday',
          isVerified: false),
    ];
    rebuildUi();
  }

  Future<void> onAddStatus() async {
    rebuildUi();
  }
}

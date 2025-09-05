import 'package:m360ict_task/app_export.dart';

class ContactRepository implements IContactRepository {
  @override
  Future<List<ContactModel>> fetchContacts({String? searchValue}) async {
    await Future.delayed(const Duration(seconds: 1));

    final allContacts = [
      ContactModel(
        name: "Sayed",
        phone: "+88 01755676854",
        email: "example@gmail.com",
        address: "Dhaka Bangladesh",
        profileImage: "https://plus.unsplash.com/premium_photo-1671656349322-41de944d259b?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      ),
      ContactModel(
        name: "Kiran",
        phone: "+88 01888888888",
        email: "kiran@example.com",
        address: "Chittagong Bangladesh",
        profileImage: "https://images.unsplash.com/photo-1615109398623-88346a601842?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      ),
      ContactModel(
        name: "Rahim",
        phone: "+88 01999999999",
        email: "rahim@gmail.com",
        address: "Sylhet Bangladesh",
        profileImage: "https://images.unsplash.com/photo-1590086782957-93c06ef21604?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      ),
      ContactModel(
        name: "Ronit",
        phone: "+88 01712345678",
        email: "ronit@example.com",
        address: "Khulna Bangladesh",
        profileImage: "https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      ),
      ContactModel(
        name: "Prohibit",
        phone: "+88 01655555555",
        email: "prohibit@gmail.com",
        address: "Rajshahi Bangladesh",
        profileImage: "https://images.unsplash.com/photo-1560250097-0b93528c311a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      ),
    ];

    if (searchValue == null || searchValue.isEmpty) {
      return allContacts;
    }

    final lowerSearch = searchValue.toLowerCase();

    return allContacts.where((contact) {
      return contact.name.toLowerCase().contains(lowerSearch) ||
          contact.email.toLowerCase().contains(lowerSearch) ||
          contact.address.toLowerCase().contains(lowerSearch);
    }).toList();
  }
}

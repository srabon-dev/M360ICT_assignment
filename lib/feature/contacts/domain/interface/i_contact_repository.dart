import 'package:m360ict_task/app_export.dart';

abstract class IContactRepository {
  Future<List<ContactModel>> fetchContacts({
    String? searchValue,
  });
}
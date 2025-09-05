import 'package:m360ict_task/app_export.dart';

part 'contacts_state.dart';

class ContactsCubit extends Cubit<ContactsState> {
  final IContactRepository repository;
  ContactsCubit(this.repository) : super(ContactsInitial());

  Future<void> fetchContacts({
   String? searchValue,
  }) async {
    try{
      emit(ContactsLoading());
      final response = await repository.fetchContacts(
        searchValue: searchValue,
      );
      emit(ContactsLoaded(response));
    }catch(_){
      emit(ContactsError("Error Fetch Contacts"));
    }
  }
}

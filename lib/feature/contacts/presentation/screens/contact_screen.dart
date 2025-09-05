import 'package:flutter/cupertino.dart';
import 'package:m360ict_task/app_export.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ContactsCubit>().fetchContacts();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("M360ICT")),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<ContactsCubit>().fetchContacts();
        },
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: CupertinoSearchTextField(
                  placeholder: "Search contacts",
                  onChanged: (value) {
                    context.read<ContactsCubit>().fetchContacts(searchValue: value);
                  },
                  borderRadius: BorderRadius.circular(30),
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                  prefixInsets: EdgeInsets.all(10),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 14.0, top: 12, bottom: 5),
                    child: BlocBuilder<ContactsCubit, ContactsState>(
                      builder: (context, state) {
                        final count = state is ContactsLoaded ? state.contacts.length : 0;
                        return Text("$count Contacts");
                      },
                    ),
                  ),
                ],
              ),
            ),
            BlocBuilder<ContactsCubit, ContactsState>(
              builder: (context, state) {
                if (state is ContactsLoading) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                } else if (state is ContactsLoaded) {
                  return SliverList(
                    delegate: SliverChildBuilderDelegate((_, index) {
                      final contact = state.contacts[index];
                      return ContactCard(contact: contact);
                    }, childCount: state.contacts.length),
                  );
                } else if (state is ContactsError) {
                  return SliverToBoxAdapter(
                    child: Center(child: Text(state.message)),
                  );
                }
                return const SliverToBoxAdapter(child: SizedBox());
              },
            ),
          ],
        ),
      ),
    );
  }
}

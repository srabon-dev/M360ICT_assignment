import 'package:m360ict_task/app_export.dart';

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TicketCubit>().fetchTickets();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("M360ICT")),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<TicketCubit>().fetchTickets();
        },
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 14.0),
                    child: BlocBuilder<TicketCubit, TicketState>(
                      builder: (context, state) {
                        final count =
                        state is TicketLoaded ? state.tickets.length : 0;
                        return Text("$count Tickets");
                      },
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.filter_list),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TicketFilterScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            BlocBuilder<TicketCubit, TicketState>(
              builder: (context, state) {
                if (state is TicketLoading) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }  else if (state is TicketLoaded) {
                  return SliverList(
                    delegate: SliverChildBuilderDelegate((_, index) {
                      final ticket = state.tickets[index];
                      return TicketCard(ticket: ticket);
                    }, childCount: state.tickets.length),
                  );
                } else if (state is TicketError) {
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

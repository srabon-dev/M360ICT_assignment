import 'package:m360ict_task/app_export.dart';

class NavigationScreen extends StatelessWidget {
  const NavigationScreen({super.key});

  static final List<Widget> _pages = [
    TicketScreen(),
    ContactScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, int>(
      builder: (context, selectedIndex) {
        return Scaffold(
          body: IndexedStack(
            index: selectedIndex,
            children: _pages,
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: selectedIndex,
            elevation: 10,
            onDestinationSelected: (index)=> context.read<NavigationCubit>().changeTab(index),
            animationDuration: const Duration(milliseconds: 400),
            indicatorColor: AppColors.lightBlue,
            surfaceTintColor: AppColors.lightBlue,
            destinations: const [
              NavigationDestination(icon: Icon(Icons.airplane_ticket_outlined), label: "Tickets"),
              NavigationDestination(icon: Icon(Icons.people_outline), label: "Contacts"),
              NavigationDestination(icon: Icon(Icons.person_outline), label: "Profile"),
            ],
          ),
        );
      },
    );
  }
}
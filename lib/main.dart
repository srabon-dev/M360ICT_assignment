import 'app_export.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<NavigationCubit>(
          create: (_) => NavigationCubit(),
        ),
        BlocProvider(create: (_) => TicketCubit(
          TicketRepository()
        )),
        BlocProvider(create: (_) => ContactsCubit(
          ContactRepository()
        )),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'M360ICT Interview Task',
      theme: appTheme,
      home: const NavigationScreen(),
    );
  }
}

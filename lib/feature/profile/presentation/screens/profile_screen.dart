import 'package:m360ict_task/app_export.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget rowCard({required String first, required String value}){
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(first, style: context.textTheme.labelMedium?.copyWith(color: AppColors.textDescription),),
          Text(value, style: context.textTheme.titleSmall),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.lightBlue
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage("https://images.unsplash.com/photo-1579038773867-044c48829161?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                          )
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Srabon Bapari", style: context.textTheme.titleMedium,),
                          Text("Flutter app developer", style: context.textTheme.labelSmall),
                        ],
                      )
                    ],
                  ),
                  IconButton(
                    icon: Icon(Icons.edit_sharp),
                    onPressed: (){},
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Basic Info", style: context.textTheme.labelSmall),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 12,
                      children: [
                        rowCard(first: "First Name", value: "Srabon"),
                        rowCard(first: "Last Name", value: "Bapari"),
                        rowCard(first: "Email", value: "srabonray.dev@gmail.com"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

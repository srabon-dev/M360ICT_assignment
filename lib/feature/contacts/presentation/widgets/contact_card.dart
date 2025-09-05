import 'package:m360ict_task/app_export.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.contact});
  final ContactModel contact;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2,
          children: [
            Row(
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
                            image: NetworkImage(contact.profileImage),
                          ),
                      ),
                    ),
                    Text(contact.name, style: context.textTheme.titleMedium,),
                  ],
                ),
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_horiz),
                  itemBuilder: (BuildContext context){
                    return [
                      const PopupMenuItem<String>(
                        value: 'edit',
                        child: Text('Edit'),
                      ),
                      const PopupMenuItem<String>(
                        value: 'view',
                        child: Text('View Contact'),
                      ),
                      const PopupMenuItem<String>(
                        value: 'delete',
                        child: Text('Delete'),
                      ),
                    ];
                  },
                ),
              ],
            ),
            rowCard(
              icon: Icons.email_outlined,
              value: contact.email,
              context: context
            ),
            rowCard(
              icon: Icons.phone_in_talk_outlined,
              value: contact.phone,
              context: context
            ),
            rowCard(
              icon: Icons.location_on_outlined,
              value: contact.address,
              context: context
            ),
          ],
        ),
      ),
    );
  }

  Widget rowCard({required IconData icon, required String value, required BuildContext context}){
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: 6,
      children: [
        Icon(icon, size: 14,color: AppColors.text,),
        Text(value, style: context.textTheme.bodyMedium?.copyWith(color: AppColors.text)),
      ],
    );
  }
}

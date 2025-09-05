import 'package:m360ict_task/app_export.dart';

class TicketCard extends StatelessWidget {
  final TicketModel ticket;

  const TicketCard({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final (textColor, bgColor, text) = _status(ticket.status);
    final priorityColor = _priorityColor(ticket.priority);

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
          spacing: 8,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 3,
              ),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text( text,
                style: context.textTheme.bodySmall?.copyWith(color: textColor, fontWeight: FontWeight.w700),
              ),
            ),
            Text(
              "#ID: ${ticket.id}",
              style: context.textTheme.bodySmall,
            ),
            Text(
              ticket.description,
              maxLines: 2,
              style: context.textTheme.labelSmall,
            ),
            Row(
              spacing: 8,
              children: [
                Text(
                  ticket.customerName,
                  style: context.textTheme.bodySmall,
                ),
                Text(
                  _formatDate(ticket.createdAt),
                  style: context.textTheme.bodySmall,
                ),
              ],
            ),
            Divider(
              height: 4,
              color: AppColors.textDescription.withValues(alpha: 0.5),
            ),
            Row(
              spacing: 8,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.textDescription.withValues(alpha: 0.4)),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    spacing: 4,
                    children: [
                      Container(
                        height: 5,
                        width: 5,
                        decoration: BoxDecoration(
                          color: priorityColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                        ticket.priority.name.capitalize(),
                        style: context.textTheme.bodySmall?.copyWith(color: AppColors.textTitle),
                      ),
                    ],
                  ),
                ),
                if (ticket.tags.isNotEmpty) ...ticket.tags.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.textDescription.withValues(alpha: 0.4),),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      tag.name.capitalize(),
                      style: context.textTheme.bodySmall?.copyWith(color: AppColors.textTitle),
                    ),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _priorityColor(TicketPriority priority) {
    switch (priority) {
      case TicketPriority.low:
        return Colors.green;
      case TicketPriority.medium:
        return Colors.orange;
      case TicketPriority.urgent:
        return Colors.red;
    }
  }

  String _formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(date);
  }

  (Color textColor, Color bg, String text) _status(TicketStatus status) {
    switch (status) {
      case TicketStatus.newTicket:
        return (Color(0xFF84c2f4), Color(0xFFe3f0fa), "New");
      case TicketStatus.firstResponseOverdue:
        return (Color(0xFFfeac0f), Color(0xFFfaf1dd), "First response overdue");
      case TicketStatus.customerResponded:
        return (Color(0xFF857ac6), Color(0xFFe6e5f2), "Customer Responded");
      case TicketStatus.overdue:
        return (Color(0xFFfd6073), Color(0xFFfae5e8), "Overdue");
    }
  }
}

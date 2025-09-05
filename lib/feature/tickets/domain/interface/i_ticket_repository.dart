import 'package:m360ict_task/app_export.dart';

abstract class ITicketRepository {
  Future<List<TicketModel>> fetchTickets({
    List<TicketStatus>? statuses,
    TicketPriority? priority,
    TicketTag? tag,
  });
}

import 'package:m360ict_task/app_export.dart';

class TicketRepository implements ITicketRepository {

  @override
  Future<List<TicketModel>> fetchTickets({
    List<TicketStatus>? statuses,
    TicketPriority? priority,
    TicketTag? tag,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    final allTickets = [
      TicketModel(
        id: "556756566",
        customerName: "Sayed",
        createdAt: DateTime(2024, 12, 24, 15, 45),
        subject: "Subject",
        description: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
        status: TicketStatus.newTicket,
        priority: TicketPriority.urgent,
        tags: [TicketTag.open, TicketTag.spam],
      ),
      TicketModel(
        id: "565655656",
        customerName: "Rahim",
        createdAt: DateTime(2022, 12, 23, 11, 20),
        subject: "Subject",
        description: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s",
        status: TicketStatus.customerResponded,
        priority: TicketPriority.medium,
        tags: [TicketTag.closed, TicketTag.spam],
      ),
      TicketModel(
        id: "565654656",
        customerName: "Karim",
        createdAt: DateTime(2025, 12, 20, 09, 10),
        subject: "Subject",
        description: "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour",
        status: TicketStatus.firstResponseOverdue,
        priority: TicketPriority.low,
        tags: [TicketTag.open],
      ),
      TicketModel(
        id: "5465645654",
        customerName: "Prohibit",
        createdAt: DateTime(2022, 12, 20, 09, 10),
        subject: "Subject",
        description: "If you are going to use a passage of Lorem Ipsum, you need to be sure there isn't anything embarrassing hidden in the middle of text.",
        status: TicketStatus.overdue,
        priority: TicketPriority.low,
        tags: [TicketTag.closed, TicketTag.spam],
      ),
      TicketModel(
        id: "5567465656",
        customerName: "Ronit",
        createdAt: DateTime(2023, 12, 20, 09, 10),
        subject: "Subject",
        description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
        status: TicketStatus.newTicket,
        priority: TicketPriority.low,
        tags: [TicketTag.closed, TicketTag.spam],
      ),
      TicketModel(
        id: "556756566",
        customerName: "Sayed",
        createdAt: DateTime(2024, 12, 24, 15, 45),
        subject: "Subject",
        description: "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
        status: TicketStatus.newTicket,
        priority: TicketPriority.urgent,
        tags: [TicketTag.open, TicketTag.spam],
      ),
      TicketModel(
        id: "565655656",
        customerName: "Rahim",
        createdAt: DateTime(2022, 12, 23, 11, 20),
        subject: "Subject",
        description: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s",
        status: TicketStatus.customerResponded,
        priority: TicketPriority.medium,
        tags: [TicketTag.closed, TicketTag.spam],
      ),
      TicketModel(
        id: "565654656",
        customerName: "Karim",
        createdAt: DateTime(2025, 12, 20, 09, 10),
        subject: "Subject",
        description: "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour",
        status: TicketStatus.firstResponseOverdue,
        priority: TicketPriority.low,
        tags: [TicketTag.open],
      ),
      TicketModel(
        id: "5465645654",
        customerName: "Prohibit",
        createdAt: DateTime(2022, 12, 20, 09, 10),
        subject: "Subject",
        description: "If you are going to use a passage of Lorem Ipsum, you need to be sure there isn't anything embarrassing hidden in the middle of text.",
        status: TicketStatus.overdue,
        priority: TicketPriority.low,
        tags: [TicketTag.closed, TicketTag.spam],
      ),
      TicketModel(
        id: "5567465656",
        customerName: "Ronit",
        createdAt: DateTime(2023, 12, 20, 09, 10),
        subject: "Subject",
        description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
        status: TicketStatus.newTicket,
        priority: TicketPriority.low,
        tags: [TicketTag.closed, TicketTag.spam],
      ),
    ];

    final filteredTickets = allTickets.where((ticket) {
      final statusMatch = statuses == null || statuses.isEmpty || statuses.contains(ticket.status);
      final priorityMatch = priority == null || ticket.priority == priority;
      final tagMatch = tag == null || ticket.tags.contains(tag);
      return statusMatch && priorityMatch && tagMatch;
    }).toList();

    return filteredTickets;
  }
}


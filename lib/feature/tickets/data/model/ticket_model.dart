import 'package:m360ict_task/utils/enum/app_enum.dart';

class TicketModel {
  final String id;
  final String customerName;
  final DateTime createdAt;
  final String subject;
  final String description;
  final TicketStatus status;
  final TicketPriority priority;
  final List<TicketTag> tags;

  TicketModel ({
    required this.id,
    required this.customerName,
    required this.createdAt,
    required this.subject,
    required this.description,
    required this.status,
    required this.priority,
    this.tags = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerName': customerName,
      'createdAt': createdAt.toIso8601String(),
      'subject': subject,
      'description': description,
      'status': status.name,
      'priority': priority.name,
      'tags': tags.map((t) => t.name).toList(),
    };
  }
}


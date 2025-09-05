import 'package:m360ict_task/app_export.dart';

class TicketFilterScreen extends StatefulWidget {
  const TicketFilterScreen({super.key});

  @override
  State<TicketFilterScreen> createState() => _TicketFilterScreenState();
}

class _TicketFilterScreenState extends State<TicketFilterScreen> {
  final ValueNotifier<Map<TicketStatus, bool>> statusSelection = ValueNotifier({
    for (var s in TicketStatus.values) s: false,
  });
  final ValueNotifier<TicketPriority?> selectedPriority = ValueNotifier(null);
  final ValueNotifier<TicketTag?> selectedTag = ValueNotifier(null);

  @override
  void dispose() {
    statusSelection.dispose();
    selectedPriority.dispose();
    selectedTag.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Filter"),
        leading: IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: (){
              final isValid = statusSelection.value.values.any((v) => v) ||
                  selectedPriority.value != null ||
                  selectedTag.value != null;
              if(!isValid)return;

              final selectedStatuses = statusSelection.value.entries
                  .where((e) => e.value)
                  .map((e) => e.key)
                  .toList();

              context.read<TicketCubit>().fetchTickets(
                statuses: selectedStatuses,
                priority: selectedPriority.value,
                tag: selectedTag.value,
              );

              Navigator.pop(context);
            },
            child: Text("Apply", style: context.textTheme.bodyMedium),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Text("Status", style: context.textTheme.titleSmall),
                ValueListenableBuilder<Map<TicketStatus, bool>>(
                  valueListenable: statusSelection,
                  builder: (_, statusMap, __) {
                    return Column(
                      children: TicketStatus.values.map((status) {
                            return Row(
                              children: [
                                Checkbox(
                                  visualDensity: const VisualDensity(
                                    horizontal: -4,
                                    vertical: -4,
                                  ),
                                  value: statusMap[status],
                                  onChanged: (val) {
                                    final newMap = Map<TicketStatus, bool>.from(
                                      statusMap,
                                    );
                                    newMap[status] = val!;
                                    statusSelection.value = newMap;
                                  },
                                ),
                                Text(
                                  _status(status),
                                  style: context.textTheme.titleSmall,
                                ),
                              ],
                            );
                          },
                      ).toList(),
                    );
                  },
                ),
                Text("Priority", style: context.textTheme.titleSmall),
                ValueListenableBuilder<TicketPriority?>(
                  valueListenable: selectedPriority,
                  builder: (_, priority, __) {
                    return DropdownButtonFormField<TicketPriority>(
                      isExpanded: true,
                      hint: const Text("Select Priority"),
                      value: priority,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(
                            color: AppColors.textDescription,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(
                            color: AppColors.textDescription,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide(
                            color: AppColors.textDescription,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      items: TicketPriority.values.map((p) {
                            return DropdownMenuItem(
                              value: p,
                              child: Text(
                                p.name.capitalize(),
                                style: context.textTheme.titleSmall,
                              ),
                            );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          selectedPriority.value = val;
                        }
                      },
                    );
                  },
                ),
                Text("Tags", style: context.textTheme.titleSmall),
                ValueListenableBuilder<TicketTag?>(
                  valueListenable: selectedTag,
                  builder: (_, selected, __) {
                    return Row(
                      children: TicketTag.values.map((tag) {
                        final isSelected = tag == selected;
                        return GestureDetector(
                          onTap: () => selectedTag.value = tag,
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.lightBlue
                                    : AppColors.textDescription.withValues(alpha: 0.4),
                              ),
                              borderRadius: BorderRadius.circular(5),
                              color: isSelected ? AppColors.lightBlue.withValues(alpha: 0.2) : Colors.transparent,
                            ),
                            child: isSelected? Row(
                              spacing: 4,
                              children: [
                                Icon(Icons.check, size: 12),
                                Text(
                                  tag.name.capitalize(),
                                  style: context.textTheme.bodySmall?.copyWith(
                                    color: AppColors.textTitle,
                                  ),
                                ),
                              ],
                            ): Text(
                              tag.name.capitalize(),
                              style: context.textTheme.bodySmall?.copyWith(
                                color: AppColors.textTitle,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _status(TicketStatus status) {
    switch (status) {
      case TicketStatus.newTicket:
        return "New";
      case TicketStatus.firstResponseOverdue:
        return "First response overdue";
      case TicketStatus.customerResponded:
        return "Customer Responded";
      case TicketStatus.overdue:
        return "Overdue";
    }
  }
}

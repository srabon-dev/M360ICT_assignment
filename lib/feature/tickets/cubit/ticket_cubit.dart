import 'package:m360ict_task/app_export.dart';

part 'ticket_state.dart';

class TicketCubit extends Cubit<TicketState> {
  final ITicketRepository repository;
  TicketCubit(this.repository) : super(TicketInitial());

  Future<void> fetchTickets({
    List<TicketStatus>? statuses,
    TicketPriority? priority,
    TicketTag? tag,
  }) async {
    try{
      emit(TicketLoading());
      final response = await repository.fetchTickets(
        statuses: statuses,
        priority: priority,
        tag: tag,
      );
      emit(TicketLoaded(response));
    }catch(_){
      emit(TicketError("Error Fetch Contacts"));
    }
  }
}


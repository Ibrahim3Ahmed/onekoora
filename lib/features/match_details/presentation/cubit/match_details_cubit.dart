import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/api/api_service.dart';
import 'match_details_state.dart';

class MatchDetailsCubit extends Cubit<MatchDetailsState> {
  final ApiService apiService;

  MatchDetailsCubit(this.apiService) : super(MatchDetailsInitial());

  Future<void> fetchMatchDetails(int matchId) async {
    emit(MatchDetailsLoading());
    try {
      final data = await apiService.getMatchDetails(matchId);
      emit(MatchDetailsLoaded(data));
    } catch (e) {
      emit(MatchDetailsError(e.toString()));
    }
  }
}

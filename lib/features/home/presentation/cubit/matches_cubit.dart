import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/api/api_service.dart';
import 'matches_state.dart';

class MatchesCubit extends Cubit<MatchesState> {
  final ApiService apiService;

  MatchesCubit(this.apiService) : super(MatchesInitial());

  void loadLive() => _load(apiService.getLiveMatches());
  void loadToday() => _load(apiService.getTodayMatches());
  void loadTomorrow() => _load(apiService.getTomorrowMatches());
  void loadYesterday() => _load(apiService.getYesterdayMatches());

  Future<void> _load(Future<Map<String, dynamic>> request) async {
    emit(MatchesLoading());
    try {
      final data = await request;
      emit(MatchesLoaded(data['matches'] ?? []));
    } catch (e) {
      emit(MatchesError(e.toString()));
    }
  }
}

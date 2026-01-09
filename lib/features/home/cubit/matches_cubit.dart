import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/api/api_service.dart';
import 'matches_state.dart';

class MatchesCubit extends Cubit<MatchesState> {
  final ApiService api;

  MatchesCubit(this.api) : super(MatchesLoading());

  Future<void> loadLive() async {
    await _load(api.getLiveMatches());
  }

  Future<void> loadToday() async {
    await _load(api.getTodayMatches());
  }

  Future<void> loadTomorrow() async {
    await _load(api.getTomorrowMatches());
  }

  Future<void> loadYesterday() async {
    await _load(api.getYesterdayMatches());
  }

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

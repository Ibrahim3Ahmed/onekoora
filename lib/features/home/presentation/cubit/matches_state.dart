import 'package:equatable/equatable.dart';

abstract class MatchesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MatchesInitial extends MatchesState {}

class MatchesLoading extends MatchesState {}

class MatchesLoaded extends MatchesState {
  final List<dynamic> matches;

  MatchesLoaded(this.matches);

  @override
  List<Object?> get props => [matches];
}

class MatchesError extends MatchesState {
  final String message;

  MatchesError(this.message);

  @override
  List<Object?> get props => [message];
}

import 'package:equatable/equatable.dart';

abstract class MatchDetailsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MatchDetailsInitial extends MatchDetailsState {}

class MatchDetailsLoading extends MatchDetailsState {}

class MatchDetailsLoaded extends MatchDetailsState {
  final Map<String, dynamic> match;

  MatchDetailsLoaded(this.match);

  @override
  List<Object?> get props => [match];
}

class MatchDetailsError extends MatchDetailsState {
  final String message;

  MatchDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

import 'package:equatable/equatable.dart';
import '../../../../../core/enum/time_frame.dart';

abstract class DetailEvent extends Equatable {
  const DetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadCoinChart extends DetailEvent {
  final String coinId;
  final TimeFrame timeFrame;

  const LoadCoinChart({required this.coinId, required this.timeFrame});

  @override
  List<Object?> get props => [coinId, timeFrame];
}

class ChangeTimeFrame extends DetailEvent {
  final TimeFrame timeFrame;

  const ChangeTimeFrame(this.timeFrame);

  @override
  List<Object?> get props => [timeFrame];
}

class LoadCoinDetail extends DetailEvent {
  final String coinId;

  const LoadCoinDetail(this.coinId);
}

class ToggleAboutExpansion extends DetailEvent {}

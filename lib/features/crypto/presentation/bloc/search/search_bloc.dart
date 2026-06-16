import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SharedPreferences prefs;

  static const key = "recent_searches";

  SearchBloc(this.prefs) : super(SearchState.initial()) {
    on<LoadRecentSearches>(_load);
    on<AddSearchQuery>(_add);
    on<RemoveSearch>(_remove);
    on<UpdateQuery>(_update);
  }

  Future<void> _load(
    LoadRecentSearches event,
    Emitter<SearchState> emit,
  ) async {
    final list = prefs.getStringList(key) ?? [];
    emit(state.copyWith(recentSearches: list));
  }

  Future<void> _add(AddSearchQuery event, Emitter<SearchState> emit) async {
    final list = prefs.getStringList(key) ?? [];

    list.remove(event.query);
    list.insert(0, event.query);

    if (list.length > 10) list.removeLast();

    await prefs.setStringList(key, list);

    emit(state.copyWith(recentSearches: list));
  }

  Future<void> _remove(RemoveSearch event, Emitter<SearchState> emit) async {
    final list = prefs.getStringList(key) ?? [];

    list.remove(event.query);

    await prefs.setStringList(key, list);

    emit(state.copyWith(recentSearches: list));
  }

  void _update(UpdateQuery event, Emitter<SearchState> emit) {
    emit(state.copyWith(query: event.query));
  }
}

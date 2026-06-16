abstract class SearchEvent {}

class LoadRecentSearches extends SearchEvent {}

class AddSearchQuery extends SearchEvent {
  final String query;
  AddSearchQuery(this.query);
}

class RemoveSearch extends SearchEvent {
  final String query;
  RemoveSearch(this.query);
}

class UpdateQuery extends SearchEvent {
  final String query;
  UpdateQuery(this.query);
}

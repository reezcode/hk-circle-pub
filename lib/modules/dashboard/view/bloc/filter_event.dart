abstract class FilterEvent {}

class LoadFilterOptions extends FilterEvent {}

class SelectDivisi extends FilterEvent {
  final String divisiKode;
  final String divisiName;

  SelectDivisi({required this.divisiKode, required this.divisiName});
}

class SelectProyek extends FilterEvent {
  final String proyekKode;
  final String proyekName;

  SelectProyek({required this.proyekKode, required this.proyekName});
}

class SelectJenisKontrak extends FilterEvent {
  final String jenisKontrakKode;
  final String jenisKontrakName;

  SelectJenisKontrak(
      {required this.jenisKontrakKode, required this.jenisKontrakName});
}

class ClearAllFilters extends FilterEvent {}

class ClearDivisiFilter extends FilterEvent {}

class ClearProyekFilter extends FilterEvent {}

class ClearJenisKontrakFilter extends FilterEvent {}

class LoadProyekByDivisi extends FilterEvent {
  final String divisiKode;

  LoadProyekByDivisi(this.divisiKode);
}

class ApplyFilters extends FilterEvent {}

class SearchDivisi extends FilterEvent {
  final String query;

  SearchDivisi(this.query);
}

class SearchProyek extends FilterEvent {
  final String query;

  SearchProyek(this.query);
}

class SearchJenisKontrak extends FilterEvent {
  final String query;

  SearchJenisKontrak(this.query);
}

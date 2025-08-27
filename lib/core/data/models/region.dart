enum Region {
  dushanbe('Dushanbe', 'Душанбе', 'Душанбе'),
  gornoBadakhshan('Gorno-Badakhshan', 'Горно-Бадахшан', 'Кӯҳистони Бадахшон'),
  khatlon('Khatlon', 'Хатлон', 'Хатлон'),
  sughd('Sughd', 'Согд', 'Суғд'),
  rayonsOfRepublicanSubordination('Rayons of Republican Subordination', 'Районы республиканского подчинения', 'Ноҳияҳои тобеи ҷумҳурӣ');

  const Region(this.nameEn, this.nameRu, this.nameTg);

  final String nameEn;
  final String nameRu;
  final String nameTg;

  String getLocalizedName(String languageCode) {
    switch (languageCode) {
      case 'ru':
        return nameRu;
      case 'tg':
        return nameTg;
      default:
        return nameEn;
    }
  }

  static Region fromString(String value) {
    return Region.values.firstWhere(
      (region) => region.name == value,
      orElse: () => Region.dushanbe,
    );
  }
}

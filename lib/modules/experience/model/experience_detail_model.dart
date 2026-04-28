enum ItemType {
  bullets,
  checkbox,
  description,
  title,
  ticketRow,
  reviews,
  ad,
  gallery
}

class ExperienceDetailModel {
  final String? title;
  final String? description;
  final List<String>? bulletsText;
  final Map<String, bool>? includes;
  final bool? showSeeMore;
  final ItemType sectionType;
  final bool? checklist;

  ExperienceDetailModel({
    this.title,
    this.checklist,
    this.description,
    this.bulletsText,
    this.includes,
    this.showSeeMore,
    required this.sectionType,
  });
}

// enum -> checklist,bullets,txt, type

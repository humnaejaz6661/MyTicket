enum ItemType {
  bullets,
  bulletsWithNote,
  checkbox,
  description,
  title,
  ticketRow,
  reviews,
  ad,
}

class MurshidDetailModel {
  final String? title;
  final String? notetext;
  final String? description;
  final String? note;
  final String? titleIcon;
  final List<String>? bulletsText;
  final Map<String, bool>? includes;
  final bool? showSeeMore;
  final ItemType sectionType;
  final bool? checklist;

  MurshidDetailModel({
    this.title,
    this.notetext,
    this.checklist,
    this.description,
    this.note,
    this.titleIcon,
    this.bulletsText,
    this.includes,
    this.showSeeMore,
    required this.sectionType,
  });
}

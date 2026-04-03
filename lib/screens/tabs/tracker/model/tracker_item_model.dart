class TrackerItemModel {
  final String title;
  List<bool> weekChecks = List.generate(7, (index) => false);

  TrackerItemModel({required this.title});
}
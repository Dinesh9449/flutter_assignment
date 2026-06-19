class HomeModel {
  final String panditName;
  final int availableBookings;
  final int activeRituals;
  final int completedBookings;
  final int earnings;
  final String upcomingRitual;
  final String ritualTime;

  HomeModel({
    required this.panditName,
    required this.availableBookings,
    required this.activeRituals,
    required this.completedBookings,
    required this.earnings,
    required this.upcomingRitual,
    required this.ritualTime,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      panditName: json["panditName"] ?? '',
      availableBookings: json["availableBookings"] ?? 0,
      activeRituals: json["activeRituals"] ?? 0,
      completedBookings: json["completedBookings"] ?? 0,
      earnings: json["earnings"] ?? 0,
      upcomingRitual: json["upcomingRitual"] ?? '',
      ritualTime: json["ritualTime"] ?? '',
    );
  }

  /*
  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      panditName: json["panditName"],
      availableBookings: json["availableBookings"],
      activeRituals: json["activeRituals"],
      completedBookings: json["completedBookings"],
      earnings: json["earnings"],
      upcomingRitual: json["upcomingRitual"],
      ritualTime: json["ritualTime"],
    );
  }*/
}

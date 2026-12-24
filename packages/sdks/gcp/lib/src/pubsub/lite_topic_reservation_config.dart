import 'package:pulumi/pulumi.dart' as pulumi;

class const LiteTopicReservationConfig({
  /// The Reservation to use for this topic's throughput capacity.
  final pulumi.Input<String?>? throughputReservation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'throughputReservation': ?throughputReservation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      throughputReservation: pulumi.decodeOptionalInput(
        map['throughputReservation'],
        pulumi.decodeString,
      ),
    );
  }
}

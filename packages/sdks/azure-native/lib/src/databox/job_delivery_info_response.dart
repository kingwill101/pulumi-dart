import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional delivery info.
class const JobDeliveryInfoResponse({
  /// Scheduled date time.
  final pulumi.Input<String?>? scheduledDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scheduledDateTime': ?scheduledDateTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduledDateTime: pulumi.decodeOptionalInput(
        map['scheduledDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FutureReservationStatusLastKnownGoodStateExistingMatchingUsageInfo({
  /// Count representing minimum(FR totalCount, matching_reserved_capacity+matching_unreserved_instances).
  final pulumi.Input<String?>? count,

  /// Timestamp when the matching usage was calculated.
  final pulumi.Input<String?>? timeStamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count, 'timeStamp': ?timeStamp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeString),
      timeStamp: pulumi.decodeOptionalInput(
        map['timeStamp'],
        pulumi.decodeString,
      ),
    );
  }
}

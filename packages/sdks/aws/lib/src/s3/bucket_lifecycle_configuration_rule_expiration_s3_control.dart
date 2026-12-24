// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketLifecycleConfigurationRuleExpirationS3Control({
  /// Date the object is to be deleted. Should be in `YYYY-MM-DD` date format, e.g., `2020-09-30`.
  final pulumi.Input<String?>? date,

  /// Number of days before the object is to be deleted.
  final pulumi.Input<int?>? days,

  /// Enable to remove a delete marker with no noncurrent versions. Cannot be specified with `date` or `days`.
  final pulumi.Input<bool?>? expiredObjectDeleteMarker,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'date': ?date,
      'days': ?days,
      'expiredObjectDeleteMarker': ?expiredObjectDeleteMarker,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      date: pulumi.decodeOptionalInput(map['date'], pulumi.decodeString),
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      expiredObjectDeleteMarker: pulumi.decodeOptionalInput(
        map['expiredObjectDeleteMarker'],
        pulumi.decodeBool,
      ),
    );
  }
}

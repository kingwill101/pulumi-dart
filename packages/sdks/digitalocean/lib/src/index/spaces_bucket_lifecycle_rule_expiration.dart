// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpacesBucketLifecycleRuleExpiration({
  /// Specifies the date/time after which you want applicable objects to expire. The argument uses
  /// RFC3339 format, e.g. "2020-03-22T15:03:55Z" or parts thereof e.g. "2019-02-28".
  final pulumi.Input<String?>? date,

  /// Specifies the number of days after object creation when the applicable objects will expire.
  final pulumi.Input<int?>? days,

  /// On a versioned bucket (versioning-enabled or versioning-suspended
  /// bucket), setting this to true directs Spaces to delete expired object delete markers.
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

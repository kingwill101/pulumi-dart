// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketV2LifecycleRuleExpiration({
  /// Date after which you want the corresponding action to take effect.
  final pulumi.Input<String?>? date,

  /// Number of days after object creation when the specific rule action takes effect.
  final pulumi.Input<int?>? days,

  /// On a versioned bucket (versioning-enabled or versioning-suspended bucket), you can add this element in the lifecycle configuration to direct Amazon S3 to delete expired object delete markers. This cannot be specified with Days or Date in a Lifecycle Expiration Policy.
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

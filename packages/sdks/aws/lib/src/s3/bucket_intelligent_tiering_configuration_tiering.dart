// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketIntelligentTieringConfigurationTiering({
  /// S3 Intelligent-Tiering access tier. Valid values: `ARCHIVE_ACCESS`, `DEEP_ARCHIVE_ACCESS`.
  required final pulumi.Input<String> accessTier,

  /// Number of consecutive days of no access after which an object will be eligible to be transitioned to the corresponding tier.
  required final pulumi.Input<int> days,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessTier': accessTier, 'days': days};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeInput(map['accessTier'], pulumi.decodeString),
      days: pulumi.decodeInput(map['days'], pulumi.decodeInt),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketMetadataConfigurationMetadataConfigurationJournalTableConfigurationRecordExpiration({
  /// Number of days to retain journal table records.
  final pulumi.Input<int?>? days,

  /// Whether journal table record expiration is enabled or disabled. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> expiration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days, 'expiration': expiration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      expiration: pulumi.decodeInput(map['expiration'], pulumi.decodeString),
    );
  }
}

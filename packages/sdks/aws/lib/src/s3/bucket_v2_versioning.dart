// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketV2Versioning({
  /// Enable versioning. Once you version-enable a bucket, it can never return to an unversioned state. You can, however, suspend versioning on that bucket.
  final pulumi.Input<bool?>? enabled,

  /// Enable MFA delete for either `Change the versioning state of your bucket` or `Permanently delete an object version`. Default is `false`. This cannot be used to toggle this setting but is available to allow managed buckets to reflect the state in AWS
  final pulumi.Input<bool?>? mfaDelete,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'mfaDelete': ?mfaDelete};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      mfaDelete: pulumi.decodeOptionalInput(
        map['mfaDelete'],
        pulumi.decodeBool,
      ),
    );
  }
}

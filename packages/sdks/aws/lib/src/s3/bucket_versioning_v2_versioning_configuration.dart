// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketVersioningV2VersioningConfiguration({
  /// Whether MFA delete is enabled in the bucket versioning configuration. Valid values: `Enabled` or `Disabled`.
  final pulumi.Input<String?>? mfaDelete,

  /// Versioning state of the bucket. Valid values: `Enabled`, `Suspended`, or `Disabled`. `Disabled` should only be used when creating or importing resources that correspond to unversioned S3 buckets.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mfaDelete': ?mfaDelete, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mfaDelete: pulumi.decodeOptionalInput(
        map['mfaDelete'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}

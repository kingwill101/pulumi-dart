// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetRowLevelPermissionDataSet({
  /// ARN of the dataset that contains permissions for RLS.
  required final pulumi.Input<String> arn,

  /// User or group rules associated with the dataset that contains permissions for RLS.
  final pulumi.Input<String?>? formatVersion,

  /// Namespace associated with the dataset that contains permissions for RLS.
  final pulumi.Input<String?>? namespace,

  /// Type of permissions to use when interpreting the permissions for RLS. Valid values are `GRANT_ACCESS` and `DENY_ACCESS`.
  required final pulumi.Input<String> permissionPolicy,

  /// Status of the row-level security permission dataset. If enabled, the status is `ENABLED`. If disabled, the status is `DISABLED`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'formatVersion': ?formatVersion,
      'namespace': ?namespace,
      'permissionPolicy': permissionPolicy,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      formatVersion: pulumi.decodeOptionalInput(
        map['formatVersion'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      permissionPolicy: pulumi.decodeInput(
        map['permissionPolicy'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}

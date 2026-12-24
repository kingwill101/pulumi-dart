// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceParametersAthena({
  /// Use the `roleArn` to override an account-wide role for a specific Athena data source.
  final pulumi.Input<String?>? roleArn,

  /// Work-group to which to connect.
  final pulumi.Input<String?>? workGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roleArn': ?roleArn, 'workGroup': ?workGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      workGroup: pulumi.decodeOptionalInput(
        map['workGroup'],
        pulumi.decodeString,
      ),
    );
  }
}

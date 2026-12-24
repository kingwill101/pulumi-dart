// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceParametersRds({
  /// Database to which to connect.
  required final pulumi.Input<String> database,

  /// Instance ID to which to connect.
  required final pulumi.Input<String> instanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'database': database, 'instanceId': instanceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
    );
  }
}

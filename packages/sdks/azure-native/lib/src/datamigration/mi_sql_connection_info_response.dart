// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties required to create a connection to Azure SQL database Managed instance
class const MiSqlConnectionInfoResponse({
  /// Resource id for Azure SQL database Managed instance
  required final pulumi.Input<String> managedInstanceResourceId,

  /// Password credential.
  final pulumi.Input<String?>? password,

  /// Type of connection info
  /// Expected value is 'MiSqlConnectionInfo'.
  required final pulumi.Input<String> type,

  /// User name
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedInstanceResourceId': managedInstanceResourceId,
      'password': ?password,
      'type': type,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedInstanceResourceId: pulumi.decodeInput(
        map['managedInstanceResourceId'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}

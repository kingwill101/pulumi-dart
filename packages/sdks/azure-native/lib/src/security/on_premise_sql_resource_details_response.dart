// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the On Premise Sql resource that was assessed
class const OnPremiseSqlResourceDetailsResponse({
  /// The Sql database name installed on the machine
  required final pulumi.Input<String> databaseName,

  /// The name of the machine
  required final pulumi.Input<String> machineName,

  /// The Sql server name installed on the machine
  required final pulumi.Input<String> serverName,

  /// The platform where the assessed resource resides
  /// Expected value is 'OnPremiseSql'.
  required final pulumi.Input<String> source,

  /// The oms agent Id installed on the machine
  required final pulumi.Input<String> sourceComputerId,

  /// The unique Id of the machine
  required final pulumi.Input<String> vmuuid,

  /// Azure resource Id of the workspace the machine is attached to
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'machineName': machineName,
      'serverName': serverName,
      'source': source,
      'sourceComputerId': sourceComputerId,
      'vmuuid': vmuuid,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      sourceComputerId: pulumi.decodeInput(
        map['sourceComputerId'],
        pulumi.decodeString,
      ),
      vmuuid: pulumi.decodeInput(map['vmuuid'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The output configuration of a job step.
class JobStepOutputResponse {
  /// The resource ID of the credential to use to connect to the output destination.
  final pulumi.Input<String?>? credential;

  /// The output destination database.
  final pulumi.Input<String> databaseName;

  /// The output destination resource group.
  final pulumi.Input<String?>? resourceGroupName;

  /// The output destination schema.
  final pulumi.Input<String?>? schemaName;

  /// The output destination server name.
  final pulumi.Input<String> serverName;

  /// The output destination subscription id.
  final pulumi.Input<String?>? subscriptionId;

  /// The output destination table.
  final pulumi.Input<String> tableName;

  /// The output destination type.
  final pulumi.Input<String?>? type;

  /// Creates a new [JobStepOutputResponse].
  /// [credential] The resource ID of the credential to use to connect to the output destination.
  /// [databaseName] The output destination database.
  /// [resourceGroupName] The output destination resource group.
  /// [schemaName] The output destination schema.
  /// [serverName] The output destination server name.
  /// [subscriptionId] The output destination subscription id.
  /// [tableName] The output destination table.
  /// [type] The output destination type.
  new({
    this.credential,
    required this.databaseName,
    this.resourceGroupName,
    pulumi.Input<String?>? schemaName,
    required this.serverName,
    this.subscriptionId,
    required this.tableName,
    pulumi.Input<String?>? type,
  }) : schemaName = schemaName ?? pulumi.Input.fromValue('dbo'),
       type = type ?? pulumi.Input.fromValue('SqlDatabase');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credential': ?credential,
      'databaseName': databaseName,
      'resourceGroupName': ?resourceGroupName,
      'schemaName': ?schemaName,
      'serverName': serverName,
      'subscriptionId': ?subscriptionId,
      'tableName': tableName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credential: pulumi.decodeOptionalInput(
        map['credential'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeOptionalInput(
        map['schemaName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}

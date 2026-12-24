// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_administrators_microsoft_entra_args_doc}
/// The set of arguments for AdministratorsMicrosoftEntra.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_administrators_microsoft_entra_args_doc}
class const AdministratorsMicrosoftEntraArgs({
  /// Object identifier of the Microsoft Entra principal.
  final pulumi.Input<String?>? objectId,

  /// Name of the Microsoft Entra principal.
  final pulumi.Input<String?>? principalName,

  /// Type of Microsoft Entra principal to which the server administrator is associated.
  final pulumi.Input<dynamic>? principalType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// Identifier of the tenant in which the Microsoft Entra principal exists.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectId': ?objectId,
      'principalName': ?principalName,
      'principalType': ?principalType,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      principalName: pulumi.decodeOptionalInput(
        map['principalName'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}

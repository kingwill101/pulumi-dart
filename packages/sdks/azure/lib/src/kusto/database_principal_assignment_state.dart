// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatabasePrincipalAssignment resources.
class const DatabasePrincipalAssignmentState({
  /// The name of the cluster in which to create the resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? clusterName,

  /// The name of the database in which to create the resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseName,

  /// The name of the kusto principal assignment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The object id of the principal. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? principalId,

  /// The name of the principal.
  final pulumi.Input<String?>? principalName,

  /// The type of the principal. Valid values include `App`, `Group`, `User`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? principalType,

  /// The name of the resource group in which to create the resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The database role assigned to the principal. Valid values include `Admin`, `Ingestor`, `Monitor`, `UnrestrictedViewer`, `User` and `Viewer`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? role,

  /// The tenant id in which the principal resides. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tenantId,

  /// The name of the tenant.
  final pulumi.Input<String?>? tenantName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'databaseName': ?databaseName,
      'name': ?name,
      'principalId': ?principalId,
      'principalName': ?principalName,
      'principalType': ?principalType,
      'resourceGroupName': ?resourceGroupName,
      'role': ?role,
      'tenantId': ?tenantId,
      'tenantName': ?tenantName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      principalName: pulumi.decodeOptionalInput(
        map['principalName'],
        pulumi.decodeString,
      ),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      tenantName: pulumi.decodeOptionalInput(
        map['tenantName'],
        pulumi.decodeString,
      ),
    );
  }
}

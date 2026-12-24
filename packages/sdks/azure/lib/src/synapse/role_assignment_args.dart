// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_role_assignment_role_assignment_args_doc}
/// The set of arguments for RoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_synapse_role_assignment_role_assignment_args_doc}
class const RoleAssignmentArgs({
  /// The ID of the Principal (User, Group or Service Principal) to assign the Synapse Role Definition to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> principalId,

  /// The Type of the Principal. One of `User`, `Group` or `ServicePrincipal`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** While `principalType` is optional, it's still recommended to set this value, as some Synapse use-cases may not work correctly if this is not specified. Service Principals for example can't run SQL statements using `Entra ID` authentication if `principalType` is not set to `ServicePrincipal`.
  final pulumi.Input<String?>? principalType,

  /// The Role Name of the Synapse Built-In Role. Possible values are `Apache Spark Administrator`, `Synapse Administrator`, `Synapse Artifact Publisher`, `Synapse Artifact User`, `Synapse Compute Operator`, `Synapse Contributor`, `Synapse Credential User`, `Synapse Linked Data Manager`, `Synapse Monitoring Operator`, `Synapse SQL Administrator` and `Synapse User`. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** Currently, the Synapse built-in roles are `Apache Spark Administrator`, `Synapse Administrator`, `Synapse Artifact Publisher`, `Synapse Artifact User`, `Synapse Compute Operator`, `Synapse Contributor`, `Synapse Credential User`, `Synapse Linked Data Manager`, `Synapse Monitoring Operator`, `Synapse SQL Administrator` and `Synapse User`.
  ///
  /// &gt; **NOTE:** Old roles are still supported: `Workspace Admin`, `Apache Spark Admin`, `Sql Admin`. These values will be removed in the next Major Version 3.0.
  required final pulumi.Input<String> roleName,

  /// The Synapse Spark Pool which the Synapse Role Assignment applies to. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** A Synapse firewall rule including local IP is needed to allow access. Only one of `synapseWorkspaceId`, `synapseSparkPoolId` must be set.
  final pulumi.Input<String?>? synapseSparkPoolId,

  /// The Synapse Workspace which the Synapse Role Assignment applies to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? synapseWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'principalType': ?principalType,
      'roleName': roleName,
      'synapseSparkPoolId': ?synapseSparkPoolId,
      'synapseWorkspaceId': ?synapseWorkspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      principalType: pulumi.decodeOptionalInput(
        map['principalType'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
      synapseSparkPoolId: pulumi.decodeOptionalInput(
        map['synapseSparkPoolId'],
        pulumi.decodeString,
      ),
      synapseWorkspaceId: pulumi.decodeOptionalInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}

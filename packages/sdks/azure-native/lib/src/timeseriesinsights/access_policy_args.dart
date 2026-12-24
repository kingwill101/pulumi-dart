// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_timeseriesinsights_access_policy_args_doc}
/// The set of arguments for AccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_timeseriesinsights_access_policy_args_doc}
class const AccessPolicyArgs({
  /// Name of the access policy.
  final pulumi.Input<String?>? accessPolicyName,

  /// An description of the access policy.
  final pulumi.Input<String?>? description,

  /// The name of the Time Series Insights environment associated with the specified resource group.
  required final pulumi.Input<String> environmentName,

  /// The objectId of the principal in Azure Active Directory.
  final pulumi.Input<String?>? principalObjectId,

  /// Name of an Azure Resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The list of roles the principal is assigned on the environment.
  final pulumi.Input<List<dynamic>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyName': ?accessPolicyName,
      'description': ?description,
      'environmentName': environmentName,
      'principalObjectId': ?principalObjectId,
      'resourceGroupName': resourceGroupName,
      'roles': ?roles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyName: pulumi.decodeOptionalInput(
        map['accessPolicyName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      principalObjectId: pulumi.decodeOptionalInput(
        map['principalObjectId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

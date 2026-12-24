// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_policy_restriction_args_doc}
/// The set of arguments for PolicyRestriction.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_policy_restriction_args_doc}
class PolicyRestrictionArgs {
  /// Policy restrictions after an entity level
  final pulumi.Input<String?>? policyRestrictionId;

  /// Indicates if base policy should be enforced for the policy document.
  final pulumi.Input<dynamic>? requireBase;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Path to the policy document.
  final pulumi.Input<String?>? scope;

  /// The name of the API Management service.
  final pulumi.Input<String> serviceName;

  /// Creates a new [PolicyRestrictionArgs].
  /// [policyRestrictionId] Policy restrictions after an entity level
  /// [requireBase] Indicates if base policy should be enforced for the policy document.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [scope] Path to the policy document.
  /// [serviceName] The name of the API Management service.
  new({
    this.policyRestrictionId,
    pulumi.Input<dynamic>? requireBase,
    required this.resourceGroupName,
    this.scope,
    required this.serviceName,
  }) : requireBase = requireBase ?? pulumi.Input.fromValue('false');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyRestrictionId': ?policyRestrictionId,
      'requireBase': ?requireBase,
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyRestrictionId: pulumi.decodeOptionalInput(
        map['policyRestrictionId'],
        pulumi.decodeString,
      ),
      requireBase: pulumi.decodeOptionalInput(
        map['requireBase'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}

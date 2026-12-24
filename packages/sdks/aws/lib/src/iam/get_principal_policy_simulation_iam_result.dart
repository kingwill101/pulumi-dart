// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_principal_policy_simulation_context.dart';
import 'get_principal_policy_simulation_result.dart';

/// Result data returned by getPrincipalPolicySimulation.
class const GetPrincipalPolicySimulationIamResult({
  final List<String>? actionNames,
  final List<String>? additionalPoliciesJsons,

  /// `true` if all of the simulation results have decision "allowed", or `false` otherwise.
  final bool? allAllowed,
  final String? callerArn,
  final List<GetPrincipalPolicySimulationContext>? contexts,
  final String? id,
  final List<String>? permissionsBoundaryPoliciesJsons,
  final String? policySourceArn,
  final List<String>? resourceArns,
  final String? resourceHandlingOption,
  final String? resourceOwnerAccountId,
  final String? resourcePolicyJson,

  /// A set of result objects, one for each of the simulated requests, with the following nested attributes:
  final List<GetPrincipalPolicySimulationResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionNames': ?actionNames,
      'additionalPoliciesJsons': ?additionalPoliciesJsons,
      'allAllowed': ?allAllowed,
      'callerArn': ?callerArn,
      'contexts': ?switch (contexts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPrincipalPolicySimulationContext,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'permissionsBoundaryPoliciesJsons': ?permissionsBoundaryPoliciesJsons,
      'policySourceArn': ?policySourceArn,
      'resourceArns': ?resourceArns,
      'resourceHandlingOption': ?resourceHandlingOption,
      'resourceOwnerAccountId': ?resourceOwnerAccountId,
      'resourcePolicyJson': ?resourcePolicyJson,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPrincipalPolicySimulationResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionNames: pulumi.decodeOptional(
        map['actionNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      additionalPoliciesJsons: pulumi.decodeOptional(
        map['additionalPoliciesJsons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allAllowed: pulumi.decodeOptional(map['allAllowed'], pulumi.decodeBool),
      callerArn: pulumi.decodeOptional(map['callerArn'], pulumi.decodeString),
      contexts: pulumi.decodeOptional(
        map['contexts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrincipalPolicySimulationContext.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      permissionsBoundaryPoliciesJsons: pulumi.decodeOptional(
        map['permissionsBoundaryPoliciesJsons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policySourceArn: pulumi.decodeOptional(
        map['policySourceArn'],
        pulumi.decodeString,
      ),
      resourceArns: pulumi.decodeOptional(
        map['resourceArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceHandlingOption: pulumi.decodeOptional(
        map['resourceHandlingOption'],
        pulumi.decodeString,
      ),
      resourceOwnerAccountId: pulumi.decodeOptional(
        map['resourceOwnerAccountId'],
        pulumi.decodeString,
      ),
      resourcePolicyJson: pulumi.decodeOptional(
        map['resourcePolicyJson'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrincipalPolicySimulationResult.fromMap,
        ),
      ),
    );
  }
}

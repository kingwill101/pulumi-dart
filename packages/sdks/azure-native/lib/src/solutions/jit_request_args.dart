// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jit_authorization_policies.dart';
import 'jit_scheduling_policy.dart';

/// {@template pulumi_solutions_jit_request_args_doc}
/// The set of arguments for JitRequest.
/// {@endtemplate}
/// {@macro pulumi_solutions_jit_request_args_doc}
class const JitRequestArgs({
  /// The parent application id.
  required final pulumi.Input<String> applicationResourceId,

  /// The JIT authorization policies.
  required final pulumi.Input<List<JitAuthorizationPolicies>>
  jitAuthorizationPolicies,

  /// The name of the JIT request.
  final pulumi.Input<String?>? jitRequestName,

  /// The JIT request properties.
  required final pulumi.Input<JitSchedulingPolicy> jitSchedulingPolicy,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationResourceId': applicationResourceId,
      'jitAuthorizationPolicies':
          pulumi.Input.mapInputValue<
            List<JitAuthorizationPolicies>,
            List<Map<String, dynamic>>
          >(
            jitAuthorizationPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  JitAuthorizationPolicies,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jitRequestName': ?jitRequestName,
      'jitSchedulingPolicy':
          pulumi.Input.mapInputValue<JitSchedulingPolicy, Map<String, dynamic>>(
            jitSchedulingPolicy,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationResourceId: pulumi.decodeInput(
        map['applicationResourceId'],
        pulumi.decodeString,
      ),
      jitAuthorizationPolicies: pulumi.decodeInput(
        map['jitAuthorizationPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, JitAuthorizationPolicies.fromMap),
      ),
      jitRequestName: pulumi.decodeOptionalInput(
        map['jitRequestName'],
        pulumi.decodeString,
      ),
      jitSchedulingPolicy: pulumi.decodeObjectInput(
        map['jitSchedulingPolicy'],
        JitSchedulingPolicy.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

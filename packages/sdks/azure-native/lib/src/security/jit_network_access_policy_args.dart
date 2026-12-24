// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jit_network_access_policy_virtual_machine.dart';
import 'jit_network_access_request.dart';

/// {@template pulumi_security_jit_network_access_policy_args_doc}
/// The set of arguments for JitNetworkAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_security_jit_network_access_policy_args_doc}
class const JitNetworkAccessPolicyArgs({
  /// The location where ASC stores the data of the subscription. can be retrieved from Get locations
  required final pulumi.Input<String> ascLocation,

  /// Name of a Just-in-Time access configuration policy.
  final pulumi.Input<String?>? jitNetworkAccessPolicyName,

  /// Kind of the resource
  final pulumi.Input<String?>? kind,
  final pulumi.Input<List<JitNetworkAccessRequest>?>? requests,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Configurations for Microsoft.Compute/virtualMachines resource type.
  required final pulumi.Input<List<JitNetworkAccessPolicyVirtualMachine>>
  virtualMachines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ascLocation': ascLocation,
      'jitNetworkAccessPolicyName': ?jitNetworkAccessPolicyName,
      'kind': ?kind,
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            List<JitNetworkAccessRequest>,
            List<Map<String, dynamic>>
          >(
            requests,
            (value) =>
                pulumi.Input.encodeList<
                  JitNetworkAccessRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'virtualMachines':
          pulumi.Input.mapInputValue<
            List<JitNetworkAccessPolicyVirtualMachine>,
            List<Map<String, dynamic>>
          >(
            virtualMachines,
            (value) =>
                pulumi.Input.encodeList<
                  JitNetworkAccessPolicyVirtualMachine,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ascLocation: pulumi.decodeInput(map['ascLocation'], pulumi.decodeString),
      jitNetworkAccessPolicyName: pulumi.decodeOptionalInput(
        map['jitNetworkAccessPolicyName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      requests: pulumi.decodeOptionalInput(
        map['requests'],
        (value) =>
            pulumi.decodeObjectList(value, JitNetworkAccessRequest.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualMachines: pulumi.decodeInput(
        map['virtualMachines'],
        (value) => pulumi.decodeObjectList(
          value,
          JitNetworkAccessPolicyVirtualMachine.fromMap,
        ),
      ),
    );
  }
}

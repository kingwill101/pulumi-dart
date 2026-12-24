// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jit_network_access_port_rule_response.dart';

class const JitNetworkAccessPolicyVirtualMachineResponse({
  /// Resource ID of the virtual machine that is linked to this policy
  required final pulumi.Input<String> id,

  /// Port configurations for the virtual machine
  required final pulumi.Input<List<JitNetworkAccessPortRuleResponse>> ports,

  /// Public IP address of the Azure Firewall that is linked to this policy, if applicable
  final pulumi.Input<String?>? publicIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'ports':
          pulumi.Input.mapInputValue<
            List<JitNetworkAccessPortRuleResponse>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  JitNetworkAccessPortRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicIpAddress': ?publicIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(
          value,
          JitNetworkAccessPortRuleResponse.fromMap,
        ),
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}

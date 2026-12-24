// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_log_response.dart';
import 'network_interface_response.dart';
import 'security_rule_response.dart';
import 'subnet_response.dart';

/// NetworkSecurityGroup resource.
class const NetworkSecurityGroupResponse({
  /// The default security rules of network security group.
  required final pulumi.Input<List<SecurityRuleResponse>> defaultSecurityRules,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// A collection of references to flow log resources.
  required final pulumi.Input<List<FlowLogResponse>> flowLogs,

  /// When enabled, flows created from Network Security Group connections will be re-evaluated when rules are updates. Initial enablement will trigger re-evaluation.
  final pulumi.Input<bool?>? flushConnection,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// A collection of references to network interfaces.
  required final pulumi.Input<List<NetworkInterfaceResponse>> networkInterfaces,

  /// The provisioning state of the network security group resource.
  required final pulumi.Input<String> provisioningState,

  /// The resource GUID property of the network security group resource.
  required final pulumi.Input<String> resourceGuid,

  /// A collection of security rules of the network security group.
  final pulumi.Input<List<SecurityRuleResponse>?>? securityRules,

  /// A collection of references to subnets.
  required final pulumi.Input<List<SubnetResponse>> subnets,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultSecurityRules':
          pulumi.Input.mapInputValue<
            List<SecurityRuleResponse>,
            List<Map<String, dynamic>>
          >(
            defaultSecurityRules,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'flowLogs':
          pulumi.Input.mapInputValue<
            List<FlowLogResponse>,
            List<Map<String, dynamic>>
          >(
            flowLogs,
            (value) =>
                pulumi.Input.encodeList<FlowLogResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'flushConnection': ?flushConnection,
      'id': ?id,
      'location': ?location,
      'name': name,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
      'securityRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityRuleResponse>,
            List<Map<String, dynamic>>
          >(
            securityRules,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          pulumi.Input.mapInputValue<
            List<SubnetResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultSecurityRules: pulumi.decodeInput(
        map['defaultSecurityRules'],
        (value) => pulumi.decodeObjectList(value, SecurityRuleResponse.fromMap),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      flowLogs: pulumi.decodeInput(
        map['flowLogs'],
        (value) => pulumi.decodeObjectList(value, FlowLogResponse.fromMap),
      ),
      flushConnection: pulumi.decodeOptionalInput(
        map['flushConnection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      securityRules: pulumi.decodeOptionalInput(
        map['securityRules'],
        (value) => pulumi.decodeObjectList(value, SecurityRuleResponse.fromMap),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

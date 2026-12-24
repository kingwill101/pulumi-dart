// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_log_virtual_network_appliance_response.dart';
import 'network_interface_virtual_network_appliance_response.dart';
import 'security_rule_virtual_network_appliance_response.dart';
import 'subnet_response.dart';

/// NetworkSecurityGroup resource.
class const NetworkSecurityGroupVirtualNetworkApplianceResponse({
  /// The default security rules of network security group.
  required final pulumi.Input<List<SecurityRuleVirtualNetworkApplianceResponse>>
  defaultSecurityRules,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// A collection of references to flow log resources.
  required final pulumi.Input<List<FlowLogVirtualNetworkApplianceResponse>>
  flowLogs,

  /// When enabled, flows created from Network Security Group connections will be re-evaluated when rules are updates. Initial enablement will trigger re-evaluation.
  final pulumi.Input<bool?>? flushConnection,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// A collection of references to network interfaces.
  required final pulumi.Input<
    List<NetworkInterfaceVirtualNetworkApplianceResponse>
  >
  networkInterfaces,

  /// The provisioning state of the network security group resource.
  required final pulumi.Input<String> provisioningState,

  /// The resource GUID property of the network security group resource.
  required final pulumi.Input<String> resourceGuid,

  /// A collection of security rules of the network security group.
  final pulumi.Input<List<SecurityRuleVirtualNetworkApplianceResponse>?>?
  securityRules,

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
            List<SecurityRuleVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            defaultSecurityRules,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityRuleVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'flowLogs':
          pulumi.Input.mapInputValue<
            List<FlowLogVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            flowLogs,
            (value) =>
                pulumi.Input.encodeList<
                  FlowLogVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'flushConnection': ?flushConnection,
      'id': ?id,
      'location': ?location,
      'name': name,
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<NetworkInterfaceVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
      'securityRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityRuleVirtualNetworkApplianceResponse>,
            List<Map<String, dynamic>>
          >(
            securityRules,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityRuleVirtualNetworkApplianceResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          SecurityRuleVirtualNetworkApplianceResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      flowLogs: pulumi.decodeInput(
        map['flowLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          FlowLogVirtualNetworkApplianceResponse.fromMap,
        ),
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
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceVirtualNetworkApplianceResponse.fromMap,
        ),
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
        (value) => pulumi.decodeObjectList(
          value,
          SecurityRuleVirtualNetworkApplianceResponse.fromMap,
        ),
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

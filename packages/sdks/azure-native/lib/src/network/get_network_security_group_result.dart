// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_log_response.dart';
import 'network_interface_response.dart';
import 'security_rule_response.dart';
import 'subnet_response.dart';

/// Result data returned by getNetworkSecurityGroup.
class const GetNetworkSecurityGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The default security rules of network security group.
  final List<SecurityRuleResponse>? defaultSecurityRules,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// A collection of references to flow log resources.
  final List<FlowLogResponse>? flowLogs,

  /// When enabled, flows created from Network Security Group connections will be re-evaluated when rules are updates. Initial enablement will trigger re-evaluation.
  final bool? flushConnection,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// A collection of references to network interfaces.
  final List<NetworkInterfaceResponse>? networkInterfaces,

  /// The provisioning state of the network security group resource.
  final String? provisioningState,

  /// The resource GUID property of the network security group resource.
  final String? resourceGuid,

  /// A collection of security rules of the network security group.
  final List<SecurityRuleResponse>? securityRules,

  /// A collection of references to subnets.
  final List<SubnetResponse>? subnets,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'defaultSecurityRules': ?switch (defaultSecurityRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SecurityRuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'etag': ?etag,
      'flowLogs': ?switch (flowLogs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<FlowLogResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'flushConnection': ?flushConnection,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkInterfaceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'securityRules': ?switch (securityRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SecurityRuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'subnets': ?switch (subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultSecurityRules: pulumi.decodeOptional(
        map['defaultSecurityRules'],
        (value) => pulumi.decodeObjectList(value, SecurityRuleResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      flowLogs: pulumi.decodeOptional(
        map['flowLogs'],
        (value) => pulumi.decodeObjectList(value, FlowLogResponse.fromMap),
      ),
      flushConnection: pulumi.decodeOptional(
        map['flushConnection'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      securityRules: pulumi.decodeOptional(
        map['securityRules'],
        (value) => pulumi.decodeObjectList(value, SecurityRuleResponse.fromMap),
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_response.dart';
import 'security_rule_interface_endpoint_response.dart';
import 'subnet_response.dart';

/// NetworkSecurityGroup resource.
class const NetworkSecurityGroupInterfaceEndpointResponse({
  /// The default security rules of network security group.
  final pulumi.Input<List<SecurityRuleInterfaceEndpointResponse>?>?
  defaultSecurityRules,

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// A collection of references to network interfaces.
  required final pulumi.Input<List<NetworkInterfaceResponse>> networkInterfaces,

  /// The provisioning state of the public IP resource. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  final pulumi.Input<String?>? provisioningState,

  /// The resource GUID property of the network security group resource.
  final pulumi.Input<String?>? resourceGuid,

  /// A collection of security rules of the network security group.
  final pulumi.Input<List<SecurityRuleInterfaceEndpointResponse>?>?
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
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityRuleInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            defaultSecurityRules,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityRuleInterfaceEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': ?etag,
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
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'securityRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityRuleInterfaceEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            securityRules,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityRuleInterfaceEndpointResponse,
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
      defaultSecurityRules: pulumi.decodeOptionalInput(
        map['defaultSecurityRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityRuleInterfaceEndpointResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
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
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptionalInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      securityRules: pulumi.decodeOptionalInput(
        map['securityRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityRuleInterfaceEndpointResponse.fromMap,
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

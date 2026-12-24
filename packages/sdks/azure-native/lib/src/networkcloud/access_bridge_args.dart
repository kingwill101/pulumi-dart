// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_bridge_security_rule.dart';
import 'azure_resource_manager_common_types_extended_location.dart';

/// {@template pulumi_networkcloud_access_bridge_args_doc}
/// The set of arguments for AccessBridge.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_access_bridge_args_doc}
class const AccessBridgeArgs({
  /// The name of the access bridge.
  final pulumi.Input<String?>? accessBridgeName,

  /// The extended location of the resource. This property is required when creating the resource.
  required final pulumi.Input<AzureResourceManagerCommonTypesExtendedLocation>
  extendedLocation,

  /// The IPv4 subnet from which the access bridge allocates an address. This subnet must be part of the internal network specified by networkId.
  final pulumi.Input<String?>? ipv4ConnectedPrefix,

  /// The IPv6 subnet from which the access bridge allocates an address. This subnet must be part of the internal network specified by networkId.
  final pulumi.Input<String?>? ipv6ConnectedPrefix,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource ID of the internal network in a layer 3 isolation domain containing the IP subnets to use.
  required final pulumi.Input<String> networkId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The list of security rules enforced by the access bridge.
  final pulumi.Input<List<AccessBridgeSecurityRule>?>? securityRules,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessBridgeName': ?accessBridgeName,
      'extendedLocation':
          pulumi.Input.mapInputValue<
            AzureResourceManagerCommonTypesExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'ipv4ConnectedPrefix': ?ipv4ConnectedPrefix,
      'ipv6ConnectedPrefix': ?ipv6ConnectedPrefix,
      'location': ?location,
      'networkId': networkId,
      'resourceGroupName': resourceGroupName,
      'securityRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessBridgeSecurityRule>,
            List<Map<String, dynamic>>
          >(
            securityRules,
            (value) =>
                pulumi.Input.encodeList<
                  AccessBridgeSecurityRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessBridgeName: pulumi.decodeOptionalInput(
        map['accessBridgeName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        AzureResourceManagerCommonTypesExtendedLocation.fromMap,
      ),
      ipv4ConnectedPrefix: pulumi.decodeOptionalInput(
        map['ipv4ConnectedPrefix'],
        pulumi.decodeString,
      ),
      ipv6ConnectedPrefix: pulumi.decodeOptionalInput(
        map['ipv6ConnectedPrefix'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityRules: pulumi.decodeOptionalInput(
        map['securityRules'],
        (value) =>
            pulumi.decodeObjectList(value, AccessBridgeSecurityRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

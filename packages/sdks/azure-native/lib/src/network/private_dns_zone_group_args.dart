// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_dns_zone_config.dart';

/// {@template pulumi_network_private_dns_zone_group_args_doc}
/// The set of arguments for PrivateDnsZoneGroup.
/// {@endtemplate}
/// {@macro pulumi_network_private_dns_zone_group_args_doc}
class const PrivateDnsZoneGroupArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// A collection of private dns zone configurations of the private dns zone group.
  final pulumi.Input<List<PrivateDnsZoneConfig>?>? privateDnsZoneConfigs,

  /// The name of the private dns zone group.
  final pulumi.Input<String?>? privateDnsZoneGroupName,

  /// The name of the private endpoint.
  required final pulumi.Input<String> privateEndpointName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'privateDnsZoneConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateDnsZoneConfig>,
            List<Map<String, dynamic>>
          >(
            privateDnsZoneConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateDnsZoneConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateDnsZoneGroupName': ?privateDnsZoneGroupName,
      'privateEndpointName': privateEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateDnsZoneConfigs: pulumi.decodeOptionalInput(
        map['privateDnsZoneConfigs'],
        (value) => pulumi.decodeObjectList(value, PrivateDnsZoneConfig.fromMap),
      ),
      privateDnsZoneGroupName: pulumi.decodeOptionalInput(
        map['privateDnsZoneGroupName'],
        pulumi.decodeString,
      ),
      privateEndpointName: pulumi.decodeInput(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

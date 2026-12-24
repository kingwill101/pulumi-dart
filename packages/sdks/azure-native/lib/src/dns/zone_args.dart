// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';
import 'zone_type.dart';

/// {@template pulumi_dns_zone_args_doc}
/// The set of arguments for Zone.
/// {@endtemplate}
/// {@macro pulumi_dns_zone_args_doc}
class ZoneArgs {
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// A list of references to virtual networks that register hostnames in this DNS zone. This is a only when ZoneType is Private.
  final pulumi.Input<List<SubResource>?>? registrationVirtualNetworks;

  /// A list of references to virtual networks that resolve records in this DNS zone. This is a only when ZoneType is Private.
  final pulumi.Input<List<SubResource>?>? resolutionVirtualNetworks;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The name of the DNS zone (without a terminating dot).
  final pulumi.Input<String?>? zoneName;

  /// The type of this DNS zone (Public or Private).
  final pulumi.Input<ZoneType?>? zoneType;

  /// Creates a new [ZoneArgs].
  /// [location] The geo-location where the resource lives
  /// [registrationVirtualNetworks] A list of references to virtual networks that register hostnames in this DNS zone. This is a only when ZoneType is Private.
  /// [resolutionVirtualNetworks] A list of references to virtual networks that resolve records in this DNS zone. This is a only when ZoneType is Private.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  /// [zoneName] The name of the DNS zone (without a terminating dot).
  /// [zoneType] The type of this DNS zone (Public or Private).
  new({
    this.location,
    this.registrationVirtualNetworks,
    this.resolutionVirtualNetworks,
    required this.resourceGroupName,
    this.tags,
    this.zoneName,
    pulumi.Input<ZoneType?>? zoneType,
  }) : zoneType =
           zoneType ?? pulumi.Input.fromValue(ZoneType.fromValue('Public'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'registrationVirtualNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            registrationVirtualNetworks,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resolutionVirtualNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            resolutionVirtualNetworks,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'zoneName': ?zoneName,
      'zoneType': ?pulumi.Input.mapOptionalInputValue<ZoneType, String>(
        zoneType,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      registrationVirtualNetworks: pulumi.decodeOptionalInput(
        map['registrationVirtualNetworks'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      resolutionVirtualNetworks: pulumi.decodeOptionalInput(
        map['resolutionVirtualNetworks'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneName: pulumi.decodeOptionalInput(
        map['zoneName'],
        pulumi.decodeString,
      ),
      zoneType: pulumi.decodeEnumOptionalInput(
        map['zoneType'],
        ZoneType.fromValue,
      ),
    );
  }
}

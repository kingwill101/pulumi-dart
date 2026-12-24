// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';

/// {@template pulumi_networkcloud_rack_args_doc}
/// The set of arguments for Rack.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_rack_args_doc}
class const RackArgs({
  /// The value that will be used for machines in this rack to represent the availability zones that can be referenced by Hybrid AKS Clusters for node arrangement.
  required final pulumi.Input<String> availabilityZone,

  /// The extended location of the cluster associated with the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The free-form description of the rack location. (e.g. “DTN Datacenter, Floor 3, Isle 9, Rack 2B”)
  required final pulumi.Input<String> rackLocation,

  /// The name of the rack.
  final pulumi.Input<String?>? rackName,

  /// The unique identifier for the rack within Network Cloud cluster. An alternate unique alphanumeric value other than a serial number may be provided if desired.
  required final pulumi.Input<String> rackSerialNumber,

  /// The SKU for the rack.
  required final pulumi.Input<String> rackSkuId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': availabilityZone,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'rackLocation': rackLocation,
      'rackName': ?rackName,
      'rackSerialNumber': rackSerialNumber,
      'rackSkuId': rackSkuId,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      rackLocation: pulumi.decodeInput(
        map['rackLocation'],
        pulumi.decodeString,
      ),
      rackName: pulumi.decodeOptionalInput(
        map['rackName'],
        pulumi.decodeString,
      ),
      rackSerialNumber: pulumi.decodeInput(
        map['rackSerialNumber'],
        pulumi.decodeString,
      ),
      rackSkuId: pulumi.decodeInput(map['rackSkuId'], pulumi.decodeString),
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

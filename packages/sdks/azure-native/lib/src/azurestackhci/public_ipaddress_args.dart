// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'public_ipaddress_properties.dart';

/// {@template pulumi_azurestackhci_public_ipaddress_args_doc}
/// The set of arguments for PublicIPAddress.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_public_ipaddress_args_doc}
class const PublicIPAddressArgs({
  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource-specific properties for this resource.
  final pulumi.Input<PublicIPAddressProperties?>? properties,

  /// Name of the public IP
  final pulumi.Input<String?>? publicIPAddressName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'publicIPAddressName': ?publicIPAddressName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        PublicIPAddressProperties.fromMap,
      ),
      publicIPAddressName: pulumi.decodeOptionalInput(
        map['publicIPAddressName'],
        pulumi.decodeString,
      ),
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

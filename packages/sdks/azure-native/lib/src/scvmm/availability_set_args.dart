// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';

/// {@template pulumi_scvmm_availability_set_args_doc}
/// The set of arguments for AvailabilitySet.
/// {@endtemplate}
/// {@macro pulumi_scvmm_availability_set_args_doc}
class const AvailabilitySetArgs({
  /// Name of the availability set.
  final pulumi.Input<String?>? availabilitySetName,

  /// The extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Gets or sets the location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARM Id of the vmmServer resource in which this resource resides.
  final pulumi.Input<String?>? vmmServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySetName': ?availabilitySetName,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vmmServerId': ?vmmServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySetName: pulumi.decodeOptionalInput(
        map['availabilitySetName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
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
      vmmServerId: pulumi.decodeOptionalInput(
        map['vmmServerId'],
        pulumi.decodeString,
      ),
    );
  }
}

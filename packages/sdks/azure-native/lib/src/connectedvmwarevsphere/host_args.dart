// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';

/// {@template pulumi_connectedvmwarevsphere_host_args_doc}
/// The set of arguments for Host.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_host_args_doc}
class const HostArgs({
  /// Gets or sets the extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Name of the host.
  final pulumi.Input<String?>? hostName,

  /// Gets or sets the inventory Item ID for the host.
  final pulumi.Input<String?>? inventoryItemId,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final pulumi.Input<String?>? kind,

  /// Gets or sets the location.
  final pulumi.Input<String?>? location,

  /// Gets or sets the vCenter MoRef (Managed Object Reference) ID for the host.
  final pulumi.Input<String?>? moRefId,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the ARM Id of the vCenter resource in which this host resides.
  final pulumi.Input<String?>? vCenterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'hostName': ?hostName,
      'inventoryItemId': ?inventoryItemId,
      'kind': ?kind,
      'location': ?location,
      'moRefId': ?moRefId,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vCenterId': ?vCenterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      inventoryItemId: pulumi.decodeOptionalInput(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      moRefId: pulumi.decodeOptionalInput(map['moRefId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vCenterId: pulumi.decodeOptionalInput(
        map['vCenterId'],
        pulumi.decodeString,
      ),
    );
  }
}

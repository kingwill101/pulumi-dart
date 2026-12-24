// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_profile_link.dart';

/// {@template pulumi_orbital_contact_profile_contact_profile_args_doc}
/// The set of arguments for ContactProfile.
/// {@endtemplate}
/// {@macro pulumi_orbital_contact_profile_contact_profile_args_doc}
class const ContactProfileArgs({
  /// Auto-tracking configurations for a spacecraft. Possible values are `disabled`, `xBand` and `sBand`.
  required final pulumi.Input<String> autoTracking,

  /// ARM resource identifier of the Event Hub used for telemetry. Requires granting Orbital Resource Provider the rights to send telemetry into the hub.
  final pulumi.Input<String?>? eventHubUri,

  /// A list of spacecraft links. A `links` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<List<ContactProfileLink>> links,

  /// The location where the contact profile exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Maximum elevation of the antenna during the contact in decimal degrees.
  final pulumi.Input<double?>? minimumElevationDegrees,

  /// Minimum viable contact duration in ISO 8601 format. Used for listing the available contacts with a spacecraft at a given ground station.
  required final pulumi.Input<String> minimumVariableContactDuration,

  /// The name of the contact profile. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// ARM resource identifier of the subnet delegated to the Microsoft.Orbital/orbitalGateways. Needs to be at least a class C subnet, and should not have any IP created in it. Changing this forces a new resource to be created.
  required final pulumi.Input<String> networkConfigurationSubnetId,

  /// The name of the Resource Group where the contact profile exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoTracking': autoTracking,
      'eventHubUri': ?eventHubUri,
      'links':
          pulumi.Input.mapInputValue<
            List<ContactProfileLink>,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<
                  ContactProfileLink,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'minimumElevationDegrees': ?minimumElevationDegrees,
      'minimumVariableContactDuration': minimumVariableContactDuration,
      'name': ?name,
      'networkConfigurationSubnetId': networkConfigurationSubnetId,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoTracking: pulumi.decodeInput(
        map['autoTracking'],
        pulumi.decodeString,
      ),
      eventHubUri: pulumi.decodeOptionalInput(
        map['eventHubUri'],
        pulumi.decodeString,
      ),
      links: pulumi.decodeInput(
        map['links'],
        (value) => pulumi.decodeObjectList(value, ContactProfileLink.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minimumElevationDegrees: pulumi.decodeOptionalInput(
        map['minimumElevationDegrees'],
        pulumi.decodeNumber,
      ),
      minimumVariableContactDuration: pulumi.decodeInput(
        map['minimumVariableContactDuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfigurationSubnetId: pulumi.decodeInput(
        map['networkConfigurationSubnetId'],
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

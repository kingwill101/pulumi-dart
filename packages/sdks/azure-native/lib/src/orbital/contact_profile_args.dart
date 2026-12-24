// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_tracking_configuration.dart';
import 'contact_profile_link.dart';
import 'contact_profile_third_party_configuration.dart';
import 'contact_profiles_properties_network_configuration.dart';

/// {@template pulumi_orbital_contact_profile_args_doc}
/// The set of arguments for ContactProfile.
/// {@endtemplate}
/// {@macro pulumi_orbital_contact_profile_args_doc}
class const ContactProfileArgs({
  /// Auto-tracking configuration.
  final pulumi.Input<AutoTrackingConfiguration?>? autoTrackingConfiguration,

  /// Contact Profile name.
  final pulumi.Input<String?>? contactProfileName,

  /// ARM resource identifier of the Event Hub used for telemetry. Requires granting Orbital Resource Provider the rights to send telemetry into the hub.
  final pulumi.Input<String?>? eventHubUri,

  /// Links of the Contact Profile. Describes RF links, modem processing, and IP endpoints.
  required final pulumi.Input<List<ContactProfileLink>> links,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Minimum viable elevation for the contact in decimal degrees. Used for listing the available contacts with a spacecraft at a given ground station.
  final pulumi.Input<double?>? minimumElevationDegrees,

  /// Minimum viable contact duration in ISO 8601 format. Used for listing the available contacts with a spacecraft at a given ground station.
  final pulumi.Input<String?>? minimumViableContactDuration,

  /// Network configuration of customer virtual network.
  required final pulumi.Input<ContactProfilesPropertiesNetworkConfiguration>
  networkConfiguration,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Third-party mission configuration of the Contact Profile. Describes RF links, modem processing, and IP endpoints.
  final pulumi.Input<List<ContactProfileThirdPartyConfiguration>?>?
  thirdPartyConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoTrackingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AutoTrackingConfiguration,
            String
          >(autoTrackingConfiguration, (value) => value.wireValue),
      'contactProfileName': ?contactProfileName,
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
      'minimumViableContactDuration': ?minimumViableContactDuration,
      'networkConfiguration':
          pulumi.Input.mapInputValue<
            ContactProfilesPropertiesNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'thirdPartyConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContactProfileThirdPartyConfiguration>,
            List<Map<String, dynamic>>
          >(
            thirdPartyConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ContactProfileThirdPartyConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoTrackingConfiguration: pulumi.decodeEnumOptionalInput(
        map['autoTrackingConfiguration'],
        AutoTrackingConfiguration.fromValue,
      ),
      contactProfileName: pulumi.decodeOptionalInput(
        map['contactProfileName'],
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
      minimumViableContactDuration: pulumi.decodeOptionalInput(
        map['minimumViableContactDuration'],
        pulumi.decodeString,
      ),
      networkConfiguration: pulumi.decodeObjectInput(
        map['networkConfiguration'],
        ContactProfilesPropertiesNetworkConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thirdPartyConfigurations: pulumi.decodeOptionalInput(
        map['thirdPartyConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ContactProfileThirdPartyConfiguration.fromMap,
        ),
      ),
    );
  }
}

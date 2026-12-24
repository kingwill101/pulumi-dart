// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_profile_link_response.dart';
import 'contact_profile_third_party_configuration_response.dart';
import 'contact_profiles_properties_response_network_configuration.dart';
import 'system_data_response.dart';

/// Result data returned by getContactProfile.
class const GetContactProfileResult({
  /// Auto-tracking configuration.
  final String? autoTrackingConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// ARM resource identifier of the Event Hub used for telemetry. Requires granting Orbital Resource Provider the rights to send telemetry into the hub.
  final String? eventHubUri,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Links of the Contact Profile. Describes RF links, modem processing, and IP endpoints.
  final List<ContactProfileLinkResponse>? links,

  /// The geo-location where the resource lives
  final String? location,

  /// Minimum viable elevation for the contact in decimal degrees. Used for listing the available contacts with a spacecraft at a given ground station.
  final double? minimumElevationDegrees,

  /// Minimum viable contact duration in ISO 8601 format. Used for listing the available contacts with a spacecraft at a given ground station.
  final String? minimumViableContactDuration,

  /// The name of the resource
  final String? name,

  /// Network configuration of customer virtual network.
  final ContactProfilesPropertiesResponseNetworkConfiguration?
  networkConfiguration,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Third-party mission configuration of the Contact Profile. Describes RF links, modem processing, and IP endpoints.
  final List<ContactProfileThirdPartyConfigurationResponse>?
  thirdPartyConfigurations,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoTrackingConfiguration': ?autoTrackingConfiguration,
      'azureApiVersion': ?azureApiVersion,
      'eventHubUri': ?eventHubUri,
      'id': ?id,
      'links': ?switch (links) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ContactProfileLinkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'minimumElevationDegrees': ?minimumElevationDegrees,
      'minimumViableContactDuration': ?minimumViableContactDuration,
      'name': ?name,
      'networkConfiguration': ?networkConfiguration?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'thirdPartyConfigurations': ?switch (thirdPartyConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ContactProfileThirdPartyConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoTrackingConfiguration: pulumi.decodeOptional(
        map['autoTrackingConfiguration'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      eventHubUri: pulumi.decodeOptional(
        map['eventHubUri'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      links: pulumi.decodeOptional(
        map['links'],
        (value) =>
            pulumi.decodeObjectList(value, ContactProfileLinkResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minimumElevationDegrees: pulumi.decodeOptional(
        map['minimumElevationDegrees'],
        pulumi.decodeNumber,
      ),
      minimumViableContactDuration: pulumi.decodeOptional(
        map['minimumViableContactDuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConfiguration: pulumi.decodeNullableObject(
        map['networkConfiguration'],
        ContactProfilesPropertiesResponseNetworkConfiguration.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thirdPartyConfigurations: pulumi.decodeOptional(
        map['thirdPartyConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ContactProfileThirdPartyConfigurationResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_agent_properties_response.dart';
import 'site_spn_properties_response.dart';

/// Class for site properties.
class const SitePropertiesResponse({
  /// On-premises agent details.
  final pulumi.Input<SiteAgentPropertiesResponse?>? agentDetails,

  /// Appliance Name.
  final pulumi.Input<String?>? applianceName,

  /// ARM ID of migration hub solution for SDS.
  final pulumi.Input<String?>? discoverySolutionId,

  /// Service endpoint.
  required final pulumi.Input<String> serviceEndpoint,

  /// Service principal identity details used by agent for communication to the service.
  final pulumi.Input<SiteSpnPropertiesResponse?>?
  servicePrincipalIdentityDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SiteAgentPropertiesResponse,
            Map<String, dynamic>
          >(agentDetails, (value) => value.toMap()),
      'applianceName': ?applianceName,
      'discoverySolutionId': ?discoverySolutionId,
      'serviceEndpoint': serviceEndpoint,
      'servicePrincipalIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SiteSpnPropertiesResponse,
            Map<String, dynamic>
          >(servicePrincipalIdentityDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentDetails: pulumi.decodeOptionalObjectInput(
        map['agentDetails'],
        SiteAgentPropertiesResponse.fromMap,
      ),
      applianceName: pulumi.decodeOptionalInput(
        map['applianceName'],
        pulumi.decodeString,
      ),
      discoverySolutionId: pulumi.decodeOptionalInput(
        map['discoverySolutionId'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeInput(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      servicePrincipalIdentityDetails: pulumi.decodeOptionalObjectInput(
        map['servicePrincipalIdentityDetails'],
        SiteSpnPropertiesResponse.fromMap,
      ),
    );
  }
}

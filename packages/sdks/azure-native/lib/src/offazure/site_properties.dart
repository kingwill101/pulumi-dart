// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_agent_properties.dart';
import 'site_spn_properties.dart';

/// Class for site properties.
class const SiteProperties({
  /// On-premises agent details.
  final pulumi.Input<SiteAgentProperties?>? agentDetails,

  /// Appliance Name.
  final pulumi.Input<String?>? applianceName,

  /// ARM ID of migration hub solution for SDS.
  final pulumi.Input<String?>? discoverySolutionId,

  /// Service principal identity details used by agent for communication to the service.
  final pulumi.Input<SiteSpnProperties?>? servicePrincipalIdentityDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SiteAgentProperties,
            Map<String, dynamic>
          >(agentDetails, (value) => value.toMap()),
      'applianceName': ?applianceName,
      'discoverySolutionId': ?discoverySolutionId,
      'servicePrincipalIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SiteSpnProperties,
            Map<String, dynamic>
          >(servicePrincipalIdentityDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentDetails: pulumi.decodeOptionalObjectInput(
        map['agentDetails'],
        SiteAgentProperties.fromMap,
      ),
      applianceName: pulumi.decodeOptionalInput(
        map['applianceName'],
        pulumi.decodeString,
      ),
      discoverySolutionId: pulumi.decodeOptionalInput(
        map['discoverySolutionId'],
        pulumi.decodeString,
      ),
      servicePrincipalIdentityDetails: pulumi.decodeOptionalObjectInput(
        map['servicePrincipalIdentityDetails'],
        SiteSpnProperties.fromMap,
      ),
    );
  }
}

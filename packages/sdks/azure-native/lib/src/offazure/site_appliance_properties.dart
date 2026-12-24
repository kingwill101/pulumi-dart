// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_agent_properties.dart';
import 'site_spn_properties.dart';

/// Class for site appliance properties.
class const SiteApplianceProperties({
  /// Gets or sets the on-premises agent details.
  final pulumi.Input<SiteAgentProperties?>? agentDetails,

  /// Gets or sets the Appliance Name.
  final pulumi.Input<String?>? applianceName,

  /// Gets or sets the service principal identity details used by agent for  communication              to the service.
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
      servicePrincipalIdentityDetails: pulumi.decodeOptionalObjectInput(
        map['servicePrincipalIdentityDetails'],
        SiteSpnProperties.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_agent_properties.dart';
import 'site_spn_properties.dart';

/// {@template pulumi_offazure_hyperv_sites_controller_args_doc}
/// The set of arguments for HypervSitesController.
/// {@endtemplate}
/// {@macro pulumi_offazure_hyperv_sites_controller_args_doc}
class const HypervSitesControllerArgs({
  /// Gets or sets the on-premises agent details.
  final pulumi.Input<SiteAgentProperties?>? agentDetails,

  /// Gets or sets the Appliance Name.
  final pulumi.Input<String?>? applianceName,

  /// Gets or sets the ARM ID of migration hub solution for SDS.
  final pulumi.Input<String?>? discoverySolutionId,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The status of the last operation.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the service principal identity details used by agent for
  /// communication
  /// to the service.
  final pulumi.Input<SiteSpnProperties?>? servicePrincipalIdentityDetails,

  /// Site name
  final pulumi.Input<String?>? siteName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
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
      'location': ?location,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'servicePrincipalIdentityDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SiteSpnProperties,
            Map<String, dynamic>
          >(servicePrincipalIdentityDetails, (value) => value.toMap()),
      'siteName': ?siteName,
      'tags': ?tags,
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servicePrincipalIdentityDetails: pulumi.decodeOptionalObjectInput(
        map['servicePrincipalIdentityDetails'],
        SiteSpnProperties.fromMap,
      ),
      siteName: pulumi.decodeOptionalInput(
        map['siteName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_appliance_properties.dart';

/// {@template pulumi_offazure_web_app_sites_controller_args_doc}
/// The set of arguments for WebAppSitesController.
/// {@endtemplate}
/// {@macro pulumi_offazure_web_app_sites_controller_args_doc}
class const WebAppSitesControllerArgs({
  /// Gets or sets the discovery scenario.
  final pulumi.Input<dynamic>? discoveryScenario,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the appliance details used by service to communicate
  ///
  /// to the appliance.
  final pulumi.Input<List<SiteApplianceProperties>?>?
  siteAppliancePropertiesCollection,

  /// Site name
  required final pulumi.Input<String> siteName,

  /// Web app site name.
  final pulumi.Input<String?>? webAppSiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveryScenario': ?discoveryScenario,
      'resourceGroupName': resourceGroupName,
      'siteAppliancePropertiesCollection':
          ?pulumi.Input.mapOptionalInputValue<
            List<SiteApplianceProperties>,
            List<Map<String, dynamic>>
          >(
            siteAppliancePropertiesCollection,
            (value) =>
                pulumi.Input.encodeList<
                  SiteApplianceProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'siteName': siteName,
      'webAppSiteName': ?webAppSiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveryScenario: pulumi.decodeOptionalInput(
        map['discoveryScenario'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteAppliancePropertiesCollection: pulumi.decodeOptionalInput(
        map['siteAppliancePropertiesCollection'],
        (value) =>
            pulumi.decodeObjectList(value, SiteApplianceProperties.fromMap),
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      webAppSiteName: pulumi.decodeOptionalInput(
        map['webAppSiteName'],
        pulumi.decodeString,
      ),
    );
  }
}

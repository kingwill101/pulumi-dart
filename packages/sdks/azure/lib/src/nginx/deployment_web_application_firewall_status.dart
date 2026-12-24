// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_web_application_firewall_status_attack_signatures_package.dart';
import 'deployment_web_application_firewall_status_bot_signatures_package.dart';
import 'deployment_web_application_firewall_status_component_version.dart';
import 'deployment_web_application_firewall_status_threat_campaigns_package.dart';

class const DeploymentWebApplicationFirewallStatus({
  /// One or more `attackSignaturesPackage` blocks as defined below.
  final pulumi.Input<
    List<DeploymentWebApplicationFirewallStatusAttackSignaturesPackage>?
  >?
  attackSignaturesPackages,

  /// One or more `botSignaturesPackage` blocks as defined below.
  final pulumi.Input<
    List<DeploymentWebApplicationFirewallStatusBotSignaturesPackage>?
  >?
  botSignaturesPackages,

  /// One or more `componentVersions` blocks as defined below.
  final pulumi.Input<
    List<DeploymentWebApplicationFirewallStatusComponentVersion>?
  >?
  componentVersions,

  /// One or more `threatCampaignsPackage` blocks as defined below.
  final pulumi.Input<
    List<DeploymentWebApplicationFirewallStatusThreatCampaignsPackage>?
  >?
  threatCampaignsPackages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackSignaturesPackages':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentWebApplicationFirewallStatusAttackSignaturesPackage>,
            List<Map<String, dynamic>>
          >(
            attackSignaturesPackages,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentWebApplicationFirewallStatusAttackSignaturesPackage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'botSignaturesPackages':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentWebApplicationFirewallStatusBotSignaturesPackage>,
            List<Map<String, dynamic>>
          >(
            botSignaturesPackages,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentWebApplicationFirewallStatusBotSignaturesPackage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'componentVersions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentWebApplicationFirewallStatusComponentVersion>,
            List<Map<String, dynamic>>
          >(
            componentVersions,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentWebApplicationFirewallStatusComponentVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threatCampaignsPackages':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentWebApplicationFirewallStatusThreatCampaignsPackage>,
            List<Map<String, dynamic>>
          >(
            threatCampaignsPackages,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentWebApplicationFirewallStatusThreatCampaignsPackage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackSignaturesPackages: pulumi.decodeOptionalInput(
        map['attackSignaturesPackages'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentWebApplicationFirewallStatusAttackSignaturesPackage.fromMap,
        ),
      ),
      botSignaturesPackages: pulumi.decodeOptionalInput(
        map['botSignaturesPackages'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentWebApplicationFirewallStatusBotSignaturesPackage.fromMap,
        ),
      ),
      componentVersions: pulumi.decodeOptionalInput(
        map['componentVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentWebApplicationFirewallStatusComponentVersion.fromMap,
        ),
      ),
      threatCampaignsPackages: pulumi.decodeOptionalInput(
        map['threatCampaignsPackages'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentWebApplicationFirewallStatusThreatCampaignsPackage.fromMap,
        ),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_deployment_web_application_firewall_status_attack_signatures_package.dart';
import 'get_deployment_web_application_firewall_status_bot_signatures_package.dart';
import 'get_deployment_web_application_firewall_status_component_version.dart';
import 'get_deployment_web_application_firewall_status_threat_campaigns_package.dart';

class const GetDeploymentWebApplicationFirewallStatus({
  /// Indicates the version of the attack signatures package used by NGINX App Protect.
  required final pulumi.Input<
    List<GetDeploymentWebApplicationFirewallStatusAttackSignaturesPackage>
  >
  attackSignaturesPackages,

  /// Indicates the version of the bot signatures package used by NGINX App Protect.
  required final pulumi.Input<
    List<GetDeploymentWebApplicationFirewallStatusBotSignaturesPackage>
  >
  botSignaturesPackages,

  /// Indicates the version of the WAF Engine and Nginx WAF Module used by NGINX App Protect.
  required final pulumi.Input<
    List<GetDeploymentWebApplicationFirewallStatusComponentVersion>
  >
  componentVersions,

  /// Indicates the version of the threat campaigns package used by NGINX App Protect.
  required final pulumi.Input<
    List<GetDeploymentWebApplicationFirewallStatusThreatCampaignsPackage>
  >
  threatCampaignsPackages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attackSignaturesPackages':
          pulumi.Input.mapInputValue<
            List<
              GetDeploymentWebApplicationFirewallStatusAttackSignaturesPackage
            >,
            List<Map<String, dynamic>>
          >(
            attackSignaturesPackages,
            (value) =>
                pulumi.Input.encodeList<
                  GetDeploymentWebApplicationFirewallStatusAttackSignaturesPackage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'botSignaturesPackages':
          pulumi.Input.mapInputValue<
            List<GetDeploymentWebApplicationFirewallStatusBotSignaturesPackage>,
            List<Map<String, dynamic>>
          >(
            botSignaturesPackages,
            (value) =>
                pulumi.Input.encodeList<
                  GetDeploymentWebApplicationFirewallStatusBotSignaturesPackage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'componentVersions':
          pulumi.Input.mapInputValue<
            List<GetDeploymentWebApplicationFirewallStatusComponentVersion>,
            List<Map<String, dynamic>>
          >(
            componentVersions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDeploymentWebApplicationFirewallStatusComponentVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threatCampaignsPackages':
          pulumi.Input.mapInputValue<
            List<
              GetDeploymentWebApplicationFirewallStatusThreatCampaignsPackage
            >,
            List<Map<String, dynamic>>
          >(
            threatCampaignsPackages,
            (value) =>
                pulumi.Input.encodeList<
                  GetDeploymentWebApplicationFirewallStatusThreatCampaignsPackage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attackSignaturesPackages: pulumi.decodeInput(
        map['attackSignaturesPackages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentWebApplicationFirewallStatusAttackSignaturesPackage
              .fromMap,
        ),
      ),
      botSignaturesPackages: pulumi.decodeInput(
        map['botSignaturesPackages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentWebApplicationFirewallStatusBotSignaturesPackage.fromMap,
        ),
      ),
      componentVersions: pulumi.decodeInput(
        map['componentVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentWebApplicationFirewallStatusComponentVersion.fromMap,
        ),
      ),
      threatCampaignsPackages: pulumi.decodeInput(
        map['threatCampaignsPackages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentWebApplicationFirewallStatusThreatCampaignsPackage
              .fromMap,
        ),
      ),
    );
  }
}

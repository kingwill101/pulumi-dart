// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_deployment_config.dart';
import 'feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_monitoring.dart';
import 'feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_policy_content.dart';

class const FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfig({
  /// Interval for Policy Controller Audit scans (in seconds). When set to 0, this disables audit functionality altogether.
  final pulumi.Input<int?>? auditIntervalSeconds,

  /// The maximum number of audit violations to be stored in a constraint. If not set, the internal default of 20 will be used.
  final pulumi.Input<int?>? constraintViolationLimit,

  /// Map of deployment configs to deployments ("admission", "audit", "mutation").
  /// Structure is documented below.
  final pulumi.Input<
    List<
      FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig
    >?
  >?
  deploymentConfigs,

  /// The set of namespaces that are excluded from Policy Controller checks. Namespaces do not need to currently exist on the cluster.
  final pulumi.Input<List<String>?>? exemptableNamespaces,

  /// Configures the mode of the Policy Controller installation
  /// Possible values are: `INSTALL_SPEC_UNSPECIFIED`, `INSTALL_SPEC_NOT_INSTALLED`, `INSTALL_SPEC_ENABLED`, `INSTALL_SPEC_SUSPENDED`, `INSTALL_SPEC_DETACHED`.
  required final pulumi.Input<String> installSpec,

  /// Logs all denies and dry run failures.
  final pulumi.Input<bool?>? logDeniesEnabled,

  /// Monitoring specifies the configuration of monitoring Policy Controller.
  /// Structure is documented below.
  final pulumi.Input<
    FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigMonitoring?
  >?
  monitoring,

  /// Enables the ability to mutate resources using Policy Controller.
  final pulumi.Input<bool?>? mutationEnabled,

  /// Specifies the desired policy content on the cluster.
  /// Structure is documented below.
  final pulumi.Input<
    FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContent?
  >?
  policyContent,

  /// Enables the ability to use Constraint Templates that reference to objects other than the object currently being evaluated.
  final pulumi.Input<bool?>? referentialRulesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditIntervalSeconds': ?auditIntervalSeconds,
      'constraintViolationLimit': ?constraintViolationLimit,
      'deploymentConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig
            >,
            List<Map<String, dynamic>>
          >(
            deploymentConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exemptableNamespaces': ?exemptableNamespaces,
      'installSpec': installSpec,
      'logDeniesEnabled': ?logDeniesEnabled,
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigMonitoring,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'mutationEnabled': ?mutationEnabled,
      'policyContent':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContent,
            Map<String, dynamic>
          >(policyContent, (value) => value.toMap()),
      'referentialRulesEnabled': ?referentialRulesEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditIntervalSeconds: pulumi.decodeOptionalInput(
        map['auditIntervalSeconds'],
        pulumi.decodeInt,
      ),
      constraintViolationLimit: pulumi.decodeOptionalInput(
        map['constraintViolationLimit'],
        pulumi.decodeInt,
      ),
      deploymentConfigs: pulumi.decodeOptionalInput(
        map['deploymentConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig
              .fromMap,
        ),
      ),
      exemptableNamespaces: pulumi.decodeOptionalInput(
        map['exemptableNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      installSpec: pulumi.decodeInput(map['installSpec'], pulumi.decodeString),
      logDeniesEnabled: pulumi.decodeOptionalInput(
        map['logDeniesEnabled'],
        pulumi.decodeBool,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigMonitoring
            .fromMap,
      ),
      mutationEnabled: pulumi.decodeOptionalInput(
        map['mutationEnabled'],
        pulumi.decodeBool,
      ),
      policyContent: pulumi.decodeOptionalObjectInput(
        map['policyContent'],
        FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContent
            .fromMap,
      ),
      referentialRulesEnabled: pulumi.decodeOptionalInput(
        map['referentialRulesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

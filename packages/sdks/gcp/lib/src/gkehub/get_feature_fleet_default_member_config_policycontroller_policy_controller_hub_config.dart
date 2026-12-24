// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_deployment_config.dart';
import 'get_feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_monitoring.dart';
import 'get_feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_policy_content.dart';

class const GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfig({
  /// Interval for Policy Controller Audit scans (in seconds). When set to 0, this disables audit functionality altogether.
  required final pulumi.Input<int> auditIntervalSeconds,

  /// The maximum number of audit violations to be stored in a constraint. If not set, the internal default of 20 will be used.
  required final pulumi.Input<int> constraintViolationLimit,

  /// Map of deployment configs to deployments ("admission", "audit", "mutation").
  required final pulumi.Input<
    List<
      GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig
    >
  >
  deploymentConfigs,

  /// The set of namespaces that are excluded from Policy Controller checks. Namespaces do not need to currently exist on the cluster.
  required final pulumi.Input<List<String>> exemptableNamespaces,

  /// Configures the mode of the Policy Controller installation Possible values: ["INSTALL_SPEC_UNSPECIFIED", "INSTALL_SPEC_NOT_INSTALLED", "INSTALL_SPEC_ENABLED", "INSTALL_SPEC_SUSPENDED", "INSTALL_SPEC_DETACHED"]
  required final pulumi.Input<String> installSpec,

  /// Logs all denies and dry run failures.
  required final pulumi.Input<bool> logDeniesEnabled,

  /// Monitoring specifies the configuration of monitoring Policy Controller.
  required final pulumi.Input<
    List<
      GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigMonitoring
    >
  >
  monitorings,

  /// Enables the ability to mutate resources using Policy Controller.
  required final pulumi.Input<bool> mutationEnabled,

  /// Specifies the desired policy content on the cluster.
  required final pulumi.Input<
    List<
      GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContent
    >
  >
  policyContents,

  /// Enables the ability to use Constraint Templates that reference to objects other than the object currently being evaluated.
  required final pulumi.Input<bool> referentialRulesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditIntervalSeconds': auditIntervalSeconds,
      'constraintViolationLimit': constraintViolationLimit,
      'deploymentConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig
            >,
            List<Map<String, dynamic>>
          >(
            deploymentConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'exemptableNamespaces': exemptableNamespaces,
      'installSpec': installSpec,
      'logDeniesEnabled': logDeniesEnabled,
      'monitorings':
          pulumi.Input.mapInputValue<
            List<
              GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigMonitoring
            >,
            List<Map<String, dynamic>>
          >(
            monitorings,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigMonitoring,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mutationEnabled': mutationEnabled,
      'policyContents':
          pulumi.Input.mapInputValue<
            List<
              GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContent
            >,
            List<Map<String, dynamic>>
          >(
            policyContents,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'referentialRulesEnabled': referentialRulesEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditIntervalSeconds: pulumi.decodeInput(
        map['auditIntervalSeconds'],
        pulumi.decodeInt,
      ),
      constraintViolationLimit: pulumi.decodeInput(
        map['constraintViolationLimit'],
        pulumi.decodeInt,
      ),
      deploymentConfigs: pulumi.decodeInput(
        map['deploymentConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigDeploymentConfig
              .fromMap,
        ),
      ),
      exemptableNamespaces: pulumi.decodeInput(
        map['exemptableNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      installSpec: pulumi.decodeInput(map['installSpec'], pulumi.decodeString),
      logDeniesEnabled: pulumi.decodeInput(
        map['logDeniesEnabled'],
        pulumi.decodeBool,
      ),
      monitorings: pulumi.decodeInput(
        map['monitorings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigMonitoring
              .fromMap,
        ),
      ),
      mutationEnabled: pulumi.decodeInput(
        map['mutationEnabled'],
        pulumi.decodeBool,
      ),
      policyContents: pulumi.decodeInput(
        map['policyContents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContent
              .fromMap,
        ),
      ),
      referentialRulesEnabled: pulumi.decodeInput(
        map['referentialRulesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

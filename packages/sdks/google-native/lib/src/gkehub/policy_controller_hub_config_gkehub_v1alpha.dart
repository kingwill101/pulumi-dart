// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_controller_hub_config_install_spec_gkehub_v1alpha.dart';
import 'policy_controller_monitoring_config_gkehub_v1alpha.dart';
import 'policy_controller_policy_content_spec_gkehub_v1alpha.dart';

/// Configuration for Policy Controller
class const PolicyControllerHubConfigGkehubV1alpha({
  /// Sets the interval for Policy Controller Audit Scans (in seconds). When set to 0, this disables audit functionality altogether.
  final pulumi.Input<String?>? auditIntervalSeconds,

  /// The maximum number of audit violations to be stored in a constraint. If not set, the internal default (currently 20) will be used.
  final pulumi.Input<String?>? constraintViolationLimit,

  /// Map of deployment configs to deployments ("admission", "audit", "mutation').
  final pulumi.Input<Map<String, String>?>? deploymentConfigs,

  /// The set of namespaces that are excluded from Policy Controller checks. Namespaces do not need to currently exist on the cluster.
  final pulumi.Input<List<String>?>? exemptableNamespaces,

  /// The install_spec represents the intended state specified by the latest request that mutated install_spec in the feature spec, not the lifecycle state of the feature observed by the Hub feature controller that is reported in the feature state.
  final pulumi.Input<PolicyControllerHubConfigInstallSpecGkehubV1alpha?>?
  installSpec,

  /// Logs all denies and dry run failures.
  final pulumi.Input<bool?>? logDeniesEnabled,

  /// Monitoring specifies the configuration of monitoring.
  final pulumi.Input<PolicyControllerMonitoringConfigGkehubV1alpha?>?
  monitoring,

  /// Enables the ability to mutate resources using Policy Controller.
  final pulumi.Input<bool?>? mutationEnabled,

  /// Specifies the desired policy content on the cluster
  final pulumi.Input<PolicyControllerPolicyContentSpecGkehubV1alpha?>?
  policyContent,

  /// Enables the ability to use Constraint Templates that reference to objects other than the object currently being evaluated.
  final pulumi.Input<bool?>? referentialRulesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditIntervalSeconds': ?auditIntervalSeconds,
      'constraintViolationLimit': ?constraintViolationLimit,
      'deploymentConfigs': ?deploymentConfigs,
      'exemptableNamespaces': ?exemptableNamespaces,
      'installSpec':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyControllerHubConfigInstallSpecGkehubV1alpha,
            String
          >(installSpec, (value) => value.wireValue),
      'logDeniesEnabled': ?logDeniesEnabled,
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyControllerMonitoringConfigGkehubV1alpha,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'mutationEnabled': ?mutationEnabled,
      'policyContent':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyControllerPolicyContentSpecGkehubV1alpha,
            Map<String, dynamic>
          >(policyContent, (value) => value.toMap()),
      'referentialRulesEnabled': ?referentialRulesEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditIntervalSeconds: pulumi.decodeOptionalInput(
        map['auditIntervalSeconds'],
        pulumi.decodeString,
      ),
      constraintViolationLimit: pulumi.decodeOptionalInput(
        map['constraintViolationLimit'],
        pulumi.decodeString,
      ),
      deploymentConfigs: pulumi.decodeOptionalInput(
        map['deploymentConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      exemptableNamespaces: pulumi.decodeOptionalInput(
        map['exemptableNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      installSpec: pulumi.decodeEnumOptionalInput(
        map['installSpec'],
        PolicyControllerHubConfigInstallSpecGkehubV1alpha.fromValue,
      ),
      logDeniesEnabled: pulumi.decodeOptionalInput(
        map['logDeniesEnabled'],
        pulumi.decodeBool,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        PolicyControllerMonitoringConfigGkehubV1alpha.fromMap,
      ),
      mutationEnabled: pulumi.decodeOptionalInput(
        map['mutationEnabled'],
        pulumi.decodeBool,
      ),
      policyContent: pulumi.decodeOptionalObjectInput(
        map['policyContent'],
        PolicyControllerPolicyContentSpecGkehubV1alpha.fromMap,
      ),
      referentialRulesEnabled: pulumi.decodeOptionalInput(
        map['referentialRulesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

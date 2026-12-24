// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_controller_monitoring_config_response_gkehub_v1alpha.dart';
import 'policy_controller_policy_content_spec_response_gkehub_v1alpha.dart';

/// Configuration for Policy Controller
class const PolicyControllerHubConfigResponseGkehubV1alpha({
  /// Sets the interval for Policy Controller Audit Scans (in seconds). When set to 0, this disables audit functionality altogether.
  required final pulumi.Input<String> auditIntervalSeconds,

  /// The maximum number of audit violations to be stored in a constraint. If not set, the internal default (currently 20) will be used.
  required final pulumi.Input<String> constraintViolationLimit,

  /// Map of deployment configs to deployments ("admission", "audit", "mutation').
  required final pulumi.Input<Map<String, String>> deploymentConfigs,

  /// The set of namespaces that are excluded from Policy Controller checks. Namespaces do not need to currently exist on the cluster.
  required final pulumi.Input<List<String>> exemptableNamespaces,

  /// The install_spec represents the intended state specified by the latest request that mutated install_spec in the feature spec, not the lifecycle state of the feature observed by the Hub feature controller that is reported in the feature state.
  required final pulumi.Input<String> installSpec,

  /// Logs all denies and dry run failures.
  required final pulumi.Input<bool> logDeniesEnabled,

  /// Monitoring specifies the configuration of monitoring.
  required final pulumi.Input<
    PolicyControllerMonitoringConfigResponseGkehubV1alpha
  >
  monitoring,

  /// Enables the ability to mutate resources using Policy Controller.
  required final pulumi.Input<bool> mutationEnabled,

  /// Specifies the desired policy content on the cluster
  required final pulumi.Input<
    PolicyControllerPolicyContentSpecResponseGkehubV1alpha
  >
  policyContent,

  /// Enables the ability to use Constraint Templates that reference to objects other than the object currently being evaluated.
  required final pulumi.Input<bool> referentialRulesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditIntervalSeconds': auditIntervalSeconds,
      'constraintViolationLimit': constraintViolationLimit,
      'deploymentConfigs': deploymentConfigs,
      'exemptableNamespaces': exemptableNamespaces,
      'installSpec': installSpec,
      'logDeniesEnabled': logDeniesEnabled,
      'monitoring':
          pulumi.Input.mapInputValue<
            PolicyControllerMonitoringConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'mutationEnabled': mutationEnabled,
      'policyContent':
          pulumi.Input.mapInputValue<
            PolicyControllerPolicyContentSpecResponseGkehubV1alpha,
            Map<String, dynamic>
          >(policyContent, (value) => value.toMap()),
      'referentialRulesEnabled': referentialRulesEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditIntervalSeconds: pulumi.decodeInput(
        map['auditIntervalSeconds'],
        pulumi.decodeString,
      ),
      constraintViolationLimit: pulumi.decodeInput(
        map['constraintViolationLimit'],
        pulumi.decodeString,
      ),
      deploymentConfigs: pulumi.decodeInput(
        map['deploymentConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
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
      monitoring: pulumi.decodeObjectInput(
        map['monitoring'],
        PolicyControllerMonitoringConfigResponseGkehubV1alpha.fromMap,
      ),
      mutationEnabled: pulumi.decodeInput(
        map['mutationEnabled'],
        pulumi.decodeBool,
      ),
      policyContent: pulumi.decodeObjectInput(
        map['policyContent'],
        PolicyControllerPolicyContentSpecResponseGkehubV1alpha.fromMap,
      ),
      referentialRulesEnabled: pulumi.decodeInput(
        map['referentialRulesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

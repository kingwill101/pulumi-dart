// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_policy_controller_monitoring_response_gkehub_v1alpha.dart';

/// Configuration for Policy Controller
class const ConfigManagementPolicyControllerResponseGkehubV1alpha({
  /// Sets the interval for Policy Controller Audit Scans (in seconds). When set to 0, this disables audit functionality altogether.
  required final pulumi.Input<String> auditIntervalSeconds,

  /// Enables the installation of Policy Controller. If false, the rest of PolicyController fields take no effect.
  required final pulumi.Input<bool> enabled,

  /// The set of namespaces that are excluded from Policy Controller checks. Namespaces do not need to currently exist on the cluster.
  required final pulumi.Input<List<String>> exemptableNamespaces,

  /// Logs all denies and dry run failures.
  required final pulumi.Input<bool> logDeniesEnabled,

  /// Monitoring specifies the configuration of monitoring.
  required final pulumi.Input<
    ConfigManagementPolicyControllerMonitoringResponseGkehubV1alpha
  >
  monitoring,

  /// Enable or disable mutation in policy controller. If true, mutation CRDs, webhook and controller deployment will be deployed to the cluster.
  required final pulumi.Input<bool> mutationEnabled,

  /// Enables the ability to use Constraint Templates that reference to objects other than the object currently being evaluated.
  required final pulumi.Input<bool> referentialRulesEnabled,

  /// Installs the default template library along with Policy Controller.
  required final pulumi.Input<bool> templateLibraryInstalled,

  /// Last time this membership spec was updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditIntervalSeconds': auditIntervalSeconds,
      'enabled': enabled,
      'exemptableNamespaces': exemptableNamespaces,
      'logDeniesEnabled': logDeniesEnabled,
      'monitoring':
          pulumi.Input.mapInputValue<
            ConfigManagementPolicyControllerMonitoringResponseGkehubV1alpha,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'mutationEnabled': mutationEnabled,
      'referentialRulesEnabled': referentialRulesEnabled,
      'templateLibraryInstalled': templateLibraryInstalled,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditIntervalSeconds: pulumi.decodeInput(
        map['auditIntervalSeconds'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      exemptableNamespaces: pulumi.decodeInput(
        map['exemptableNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logDeniesEnabled: pulumi.decodeInput(
        map['logDeniesEnabled'],
        pulumi.decodeBool,
      ),
      monitoring: pulumi.decodeObjectInput(
        map['monitoring'],
        ConfigManagementPolicyControllerMonitoringResponseGkehubV1alpha.fromMap,
      ),
      mutationEnabled: pulumi.decodeInput(
        map['mutationEnabled'],
        pulumi.decodeBool,
      ),
      referentialRulesEnabled: pulumi.decodeInput(
        map['referentialRulesEnabled'],
        pulumi.decodeBool,
      ),
      templateLibraryInstalled: pulumi.decodeInput(
        map['templateLibraryInstalled'],
        pulumi.decodeBool,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}

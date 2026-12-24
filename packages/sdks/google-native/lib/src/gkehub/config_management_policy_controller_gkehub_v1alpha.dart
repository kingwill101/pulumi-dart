// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_management_policy_controller_monitoring_gkehub_v1alpha.dart';

/// Configuration for Policy Controller
class const ConfigManagementPolicyControllerGkehubV1alpha({
  /// Sets the interval for Policy Controller Audit Scans (in seconds). When set to 0, this disables audit functionality altogether.
  final pulumi.Input<String?>? auditIntervalSeconds,

  /// Enables the installation of Policy Controller. If false, the rest of PolicyController fields take no effect.
  final pulumi.Input<bool?>? enabled,

  /// The set of namespaces that are excluded from Policy Controller checks. Namespaces do not need to currently exist on the cluster.
  final pulumi.Input<List<String>?>? exemptableNamespaces,

  /// Logs all denies and dry run failures.
  final pulumi.Input<bool?>? logDeniesEnabled,

  /// Monitoring specifies the configuration of monitoring.
  final pulumi.Input<ConfigManagementPolicyControllerMonitoringGkehubV1alpha?>?
  monitoring,

  /// Enable or disable mutation in policy controller. If true, mutation CRDs, webhook and controller deployment will be deployed to the cluster.
  final pulumi.Input<bool?>? mutationEnabled,

  /// Enables the ability to use Constraint Templates that reference to objects other than the object currently being evaluated.
  final pulumi.Input<bool?>? referentialRulesEnabled,

  /// Installs the default template library along with Policy Controller.
  final pulumi.Input<bool?>? templateLibraryInstalled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditIntervalSeconds': ?auditIntervalSeconds,
      'enabled': ?enabled,
      'exemptableNamespaces': ?exemptableNamespaces,
      'logDeniesEnabled': ?logDeniesEnabled,
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigManagementPolicyControllerMonitoringGkehubV1alpha,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'mutationEnabled': ?mutationEnabled,
      'referentialRulesEnabled': ?referentialRulesEnabled,
      'templateLibraryInstalled': ?templateLibraryInstalled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditIntervalSeconds: pulumi.decodeOptionalInput(
        map['auditIntervalSeconds'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      exemptableNamespaces: pulumi.decodeOptionalInput(
        map['exemptableNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logDeniesEnabled: pulumi.decodeOptionalInput(
        map['logDeniesEnabled'],
        pulumi.decodeBool,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        ConfigManagementPolicyControllerMonitoringGkehubV1alpha.fromMap,
      ),
      mutationEnabled: pulumi.decodeOptionalInput(
        map['mutationEnabled'],
        pulumi.decodeBool,
      ),
      referentialRulesEnabled: pulumi.decodeOptionalInput(
        map['referentialRulesEnabled'],
        pulumi.decodeBool,
      ),
      templateLibraryInstalled: pulumi.decodeOptionalInput(
        map['templateLibraryInstalled'],
        pulumi.decodeBool,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_membership_configmanagement_policy_controller_monitoring.dart';

class const FeatureMembershipConfigmanagementPolicyController({
  /// Sets the interval for Policy Controller Audit Scans (in seconds). When set to 0, this disables audit functionality altogether. Defaults to 60
  final pulumi.Input<String?>? auditIntervalSeconds,

  /// Enables the installation of Policy Controller. If false, the rest of PolicyController fields take no effect.
  final pulumi.Input<bool?>? enabled,

  /// The set of namespaces that are excluded from Policy Controller checks. Namespaces do not need to currently exist on the cluster.
  final pulumi.Input<List<String>?>? exemptableNamespaces,

  /// Logs all denies and dry run failures.
  final pulumi.Input<bool?>? logDeniesEnabled,

  /// Specifies the backends Policy Controller should export metrics to. For example, to specify metrics should be exported to Cloud Monitoring and Prometheus, specify backends: ["cloudmonitoring", "prometheus"]. Default: ["cloudmonitoring", "prometheus"]
  final pulumi.Input<
    FeatureMembershipConfigmanagementPolicyControllerMonitoring?
  >?
  monitoring,

  /// Enables mutation in policy controller. If true, mutation CRDs, webhook, and controller deployment will be deployed to the cluster.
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
            FeatureMembershipConfigmanagementPolicyControllerMonitoring,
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
        FeatureMembershipConfigmanagementPolicyControllerMonitoring.fromMap,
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'centralization_rule_for_organization_rule_source_source_logs_configuration.dart';
import 'centralization_rule_for_organization_rule_source_source_metrics_configuration.dart';

class const CentralizationRuleForOrganizationRuleSource({
  /// Set of AWS regions from which to centralize telemetry. Must contain at least one region.
  required final pulumi.Input<List<String>> regions,

  /// Scope defining which resources to include. Use organization ID format: `OrganizationId = 'o-example123456'`.
  required final pulumi.Input<String> scope,

  /// Configuration block for source logs settings. See `sourceLogsConfiguration` Block below.
  final pulumi.Input<
    CentralizationRuleForOrganizationRuleSourceSourceLogsConfiguration?
  >?
  sourceLogsConfiguration,

  /// Configuration block for source metrics settings. See `sourceMetricsConfiguration` Block below.
  final pulumi.Input<
    CentralizationRuleForOrganizationRuleSourceSourceMetricsConfiguration?
  >?
  sourceMetricsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regions': regions,
      'scope': scope,
      'sourceLogsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRuleSourceSourceLogsConfiguration,
            Map<String, dynamic>
          >(sourceLogsConfiguration, (value) => value.toMap()),
      'sourceMetricsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRuleSourceSourceMetricsConfiguration,
            Map<String, dynamic>
          >(sourceMetricsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      sourceLogsConfiguration: pulumi.decodeOptionalObjectInput(
        map['sourceLogsConfiguration'],
        CentralizationRuleForOrganizationRuleSourceSourceLogsConfiguration
            .fromMap,
      ),
      sourceMetricsConfiguration: pulumi.decodeOptionalObjectInput(
        map['sourceMetricsConfiguration'],
        CentralizationRuleForOrganizationRuleSourceSourceMetricsConfiguration
            .fromMap,
      ),
    );
  }
}

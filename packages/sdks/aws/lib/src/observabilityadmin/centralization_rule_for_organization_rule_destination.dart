// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'centralization_rule_for_organization_rule_destination_destination_logs_configuration.dart';
import 'centralization_rule_for_organization_rule_destination_destination_metrics_configuration.dart';

class const CentralizationRuleForOrganizationRuleDestination({
  /// AWS account ID where telemetry will be centralized.
  required final pulumi.Input<String> account,

  /// Configuration block for destination logs settings. See `destinationLogsConfiguration` Block below.
  final pulumi.Input<
    CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfiguration?
  >?
  destinationLogsConfiguration,

  /// Configuration block for destination metrics settings. See `destinationMetricsConfiguration` Block below.
  final pulumi.Input<
    CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfiguration?
  >?
  destinationMetricsConfiguration,

  /// AWS region where telemetry will be centralized.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': account,
      'destinationLogsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfiguration,
            Map<String, dynamic>
          >(destinationLogsConfiguration, (value) => value.toMap()),
      'destinationMetricsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfiguration,
            Map<String, dynamic>
          >(destinationMetricsConfiguration, (value) => value.toMap()),
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeInput(map['account'], pulumi.decodeString),
      destinationLogsConfiguration: pulumi.decodeOptionalObjectInput(
        map['destinationLogsConfiguration'],
        CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfiguration
            .fromMap,
      ),
      destinationMetricsConfiguration: pulumi.decodeOptionalObjectInput(
        map['destinationMetricsConfiguration'],
        CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfiguration
            .fromMap,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}

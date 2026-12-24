// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_rule_rule_destination_configuration_cloudtrail_parameters.dart';
import 'telemetry_rule_rule_destination_configuration_elb_load_balancer_logging_parameters.dart';
import 'telemetry_rule_rule_destination_configuration_log_delivery_parameters.dart';
import 'telemetry_rule_rule_destination_configuration_msk_monitoring_parameters.dart';
import 'telemetry_rule_rule_destination_configuration_vpc_flow_log_parameters.dart';
import 'telemetry_rule_rule_destination_configuration_waf_logging_parameters.dart';

class const TelemetryRuleRuleDestinationConfiguration({
  /// CloudTrail-specific parameters when CloudTrail is the source. See `cloudtrailParameters` below.
  final pulumi.Input<
    TelemetryRuleRuleDestinationConfigurationCloudtrailParameters?
  >?
  cloudtrailParameters,

  /// Pattern used to generate the destination path or name. May contain alphanumeric characters, the macros `&lt;accountId&gt;` and `&lt;resourceId&gt;`, and the symbols `_`, `/`, `-`.
  final pulumi.Input<String?>? destinationPattern,

  /// Destination type for the telemetry data (for example `cloud-watch-logs`).
  final pulumi.Input<String?>? destinationType,

  /// ELB load balancer logging parameters when the resource is an ELB. See `elbLoadBalancerLoggingParameters` below.
  final pulumi.Input<
    TelemetryRuleRuleDestinationConfigurationElbLoadBalancerLoggingParameters?
  >?
  elbLoadBalancerLoggingParameters,

  /// Amazon Bedrock AgentCore log delivery parameters. See `logDeliveryParameters` below.
  final pulumi.Input<
    TelemetryRuleRuleDestinationConfigurationLogDeliveryParameters?
  >?
  logDeliveryParameters,

  /// Amazon MSK cluster monitoring parameters. See `mskMonitoringParameters` below.
  final pulumi.Input<
    TelemetryRuleRuleDestinationConfigurationMskMonitoringParameters?
  >?
  mskMonitoringParameters,

  /// Number of days to retain the telemetry data in the destination.
  final pulumi.Input<int?>? retentionInDays,

  /// VPC Flow Logs-specific parameters when the resource is `AWS::EC2::VPC`. See `vpcFlowLogParameters` below.
  final pulumi.Input<
    TelemetryRuleRuleDestinationConfigurationVpcFlowLogParameters?
  >?
  vpcFlowLogParameters,

  /// WAF logging parameters when the resource is `AWS::WAFv2::WebACL`. See `wafLoggingParameters` below.
  final pulumi.Input<
    TelemetryRuleRuleDestinationConfigurationWafLoggingParameters?
  >?
  wafLoggingParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudtrailParameters':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleRuleDestinationConfigurationCloudtrailParameters,
            Map<String, dynamic>
          >(cloudtrailParameters, (value) => value.toMap()),
      'destinationPattern': ?destinationPattern,
      'destinationType': ?destinationType,
      'elbLoadBalancerLoggingParameters':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleRuleDestinationConfigurationElbLoadBalancerLoggingParameters,
            Map<String, dynamic>
          >(elbLoadBalancerLoggingParameters, (value) => value.toMap()),
      'logDeliveryParameters':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleRuleDestinationConfigurationLogDeliveryParameters,
            Map<String, dynamic>
          >(logDeliveryParameters, (value) => value.toMap()),
      'mskMonitoringParameters':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleRuleDestinationConfigurationMskMonitoringParameters,
            Map<String, dynamic>
          >(mskMonitoringParameters, (value) => value.toMap()),
      'retentionInDays': ?retentionInDays,
      'vpcFlowLogParameters':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleRuleDestinationConfigurationVpcFlowLogParameters,
            Map<String, dynamic>
          >(vpcFlowLogParameters, (value) => value.toMap()),
      'wafLoggingParameters':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryRuleRuleDestinationConfigurationWafLoggingParameters,
            Map<String, dynamic>
          >(wafLoggingParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudtrailParameters: pulumi.decodeOptionalObjectInput(
        map['cloudtrailParameters'],
        TelemetryRuleRuleDestinationConfigurationCloudtrailParameters.fromMap,
      ),
      destinationPattern: pulumi.decodeOptionalInput(
        map['destinationPattern'],
        pulumi.decodeString,
      ),
      destinationType: pulumi.decodeOptionalInput(
        map['destinationType'],
        pulumi.decodeString,
      ),
      elbLoadBalancerLoggingParameters: pulumi.decodeOptionalObjectInput(
        map['elbLoadBalancerLoggingParameters'],
        TelemetryRuleRuleDestinationConfigurationElbLoadBalancerLoggingParameters
            .fromMap,
      ),
      logDeliveryParameters: pulumi.decodeOptionalObjectInput(
        map['logDeliveryParameters'],
        TelemetryRuleRuleDestinationConfigurationLogDeliveryParameters.fromMap,
      ),
      mskMonitoringParameters: pulumi.decodeOptionalObjectInput(
        map['mskMonitoringParameters'],
        TelemetryRuleRuleDestinationConfigurationMskMonitoringParameters
            .fromMap,
      ),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      vpcFlowLogParameters: pulumi.decodeOptionalObjectInput(
        map['vpcFlowLogParameters'],
        TelemetryRuleRuleDestinationConfigurationVpcFlowLogParameters.fromMap,
      ),
      wafLoggingParameters: pulumi.decodeOptionalObjectInput(
        map['wafLoggingParameters'],
        TelemetryRuleRuleDestinationConfigurationWafLoggingParameters.fromMap,
      ),
    );
  }
}

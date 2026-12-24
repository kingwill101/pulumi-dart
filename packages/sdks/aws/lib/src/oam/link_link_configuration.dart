// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_link_configuration_log_group_configuration.dart';
import 'link_link_configuration_metric_configuration.dart';

class const LinkLinkConfiguration({
  /// Configuration for filtering which log groups are to send log events from the source account to the monitoring account. See `logGroupConfiguration` Block for details.
  final pulumi.Input<LinkLinkConfigurationLogGroupConfiguration?>?
  logGroupConfiguration,

  /// Configuration for filtering which metric namespaces are to be shared from the source account to the monitoring account. See `metricConfiguration` Block for details.
  final pulumi.Input<LinkLinkConfigurationMetricConfiguration?>?
  metricConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LinkLinkConfigurationLogGroupConfiguration,
            Map<String, dynamic>
          >(logGroupConfiguration, (value) => value.toMap()),
      'metricConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LinkLinkConfigurationMetricConfiguration,
            Map<String, dynamic>
          >(metricConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['logGroupConfiguration'],
        LinkLinkConfigurationLogGroupConfiguration.fromMap,
      ),
      metricConfiguration: pulumi.decodeOptionalObjectInput(
        map['metricConfiguration'],
        LinkLinkConfigurationMetricConfiguration.fromMap,
      ),
    );
  }
}

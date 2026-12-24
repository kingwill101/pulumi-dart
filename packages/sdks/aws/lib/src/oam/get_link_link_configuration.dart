// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_link_link_configuration_log_group_configuration.dart';
import 'get_link_link_configuration_metric_configuration.dart';

class const GetLinkLinkConfiguration({
  /// Configuration for filtering which log groups are to send log events from the source account to the monitoring account. See `logGroupConfiguration` Block for details.
  required final pulumi.Input<
    List<GetLinkLinkConfigurationLogGroupConfiguration>
  >
  logGroupConfigurations,

  /// Configuration for filtering which metric namespaces are to be shared from the source account to the monitoring account. See `metricConfiguration` Block for details.
  required final pulumi.Input<List<GetLinkLinkConfigurationMetricConfiguration>>
  metricConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupConfigurations':
          pulumi.Input.mapInputValue<
            List<GetLinkLinkConfigurationLogGroupConfiguration>,
            List<Map<String, dynamic>>
          >(
            logGroupConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinkLinkConfigurationLogGroupConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricConfigurations':
          pulumi.Input.mapInputValue<
            List<GetLinkLinkConfigurationMetricConfiguration>,
            List<Map<String, dynamic>>
          >(
            metricConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinkLinkConfigurationMetricConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupConfigurations: pulumi.decodeInput(
        map['logGroupConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinkLinkConfigurationLogGroupConfiguration.fromMap,
        ),
      ),
      metricConfigurations: pulumi.decodeInput(
        map['metricConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinkLinkConfigurationMetricConfiguration.fromMap,
        ),
      ),
    );
  }
}

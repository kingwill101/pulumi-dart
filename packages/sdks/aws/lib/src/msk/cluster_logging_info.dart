// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_logging_info_broker_logs.dart';

class const ClusterLoggingInfo({
  /// Configuration block for Broker Logs settings for logging info. See `brokerLogs` Block below.
  required final pulumi.Input<ClusterLoggingInfoBrokerLogs> brokerLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerLogs':
          pulumi.Input.mapInputValue<
            ClusterLoggingInfoBrokerLogs,
            Map<String, dynamic>
          >(brokerLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerLogs: pulumi.decodeObjectInput(
        map['brokerLogs'],
        ClusterLoggingInfoBrokerLogs.fromMap,
      ),
    );
  }
}

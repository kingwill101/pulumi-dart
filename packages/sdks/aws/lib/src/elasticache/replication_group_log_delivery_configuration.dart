// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationGroupLogDeliveryConfiguration({
  /// Name of either the CloudWatch Logs LogGroup or Kinesis Data Firehose resource.
  required final pulumi.Input<String> destination,

  /// For CloudWatch Logs use `cloudwatch-logs` or for Kinesis Data Firehose use `kinesis-firehose`.
  required final pulumi.Input<String> destinationType,

  /// Valid values are `json` or `text`
  required final pulumi.Input<String> logFormat,

  /// Valid values are  `slow-log` or `engine-log`. Max 1 of each.
  required final pulumi.Input<String> logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'destinationType': destinationType,
      'logFormat': logFormat,
      'logType': logType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      destinationType: pulumi.decodeInput(
        map['destinationType'],
        pulumi.decodeString,
      ),
      logFormat: pulumi.decodeInput(map['logFormat'], pulumi.decodeString),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the gateway operation.
class const GatewayOperationDetailsResponse({
  /// A value indicating the datastore collection.
  required final pulumi.Input<List<String>> dataStores,

  /// A value indicating the ESXi host name.
  required final pulumi.Input<String> hostName,

  /// A value indicating the progress percentage of gateway operation.
  required final pulumi.Input<int> progressPercentage,

  /// A value indicating the state of gateway operation.
  required final pulumi.Input<String> state,

  /// A value indicating the time elapsed for the operation in milliseconds.
  required final pulumi.Input<double> timeElapsed,

  /// A value indicating the time remaining for the operation in milliseconds.
  required final pulumi.Input<double> timeRemaining,

  /// A value indicating the upload speed in bytes per second.
  required final pulumi.Input<double> uploadSpeed,

  /// A value indicating the VMware read throughput in bytes per second.
  required final pulumi.Input<double> vmwareReadThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStores': dataStores,
      'hostName': hostName,
      'progressPercentage': progressPercentage,
      'state': state,
      'timeElapsed': timeElapsed,
      'timeRemaining': timeRemaining,
      'uploadSpeed': uploadSpeed,
      'vmwareReadThroughput': vmwareReadThroughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStores: pulumi.decodeInput(
        map['dataStores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      progressPercentage: pulumi.decodeInput(
        map['progressPercentage'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      timeElapsed: pulumi.decodeInput(map['timeElapsed'], pulumi.decodeNumber),
      timeRemaining: pulumi.decodeInput(
        map['timeRemaining'],
        pulumi.decodeNumber,
      ),
      uploadSpeed: pulumi.decodeInput(map['uploadSpeed'], pulumi.decodeNumber),
      vmwareReadThroughput: pulumi.decodeInput(
        map['vmwareReadThroughput'],
        pulumi.decodeNumber,
      ),
    );
  }
}

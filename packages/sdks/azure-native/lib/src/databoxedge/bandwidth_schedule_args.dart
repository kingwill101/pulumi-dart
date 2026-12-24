// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_bandwidth_schedule_args_doc}
/// The set of arguments for BandwidthSchedule.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_bandwidth_schedule_args_doc}
class const BandwidthScheduleArgs({
  /// The days of the week when this schedule is applicable.
  required final pulumi.Input<List<dynamic>> days,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The bandwidth schedule name which needs to be added/updated.
  final pulumi.Input<String?>? name,

  /// The bandwidth rate in Mbps.
  required final pulumi.Input<int> rateInMbps,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The start time of the schedule in UTC.
  required final pulumi.Input<String> start,

  /// The stop time of the schedule in UTC.
  required final pulumi.Input<String> stop,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': days,
      'deviceName': deviceName,
      'name': ?name,
      'rateInMbps': rateInMbps,
      'resourceGroupName': resourceGroupName,
      'start': start,
      'stop': stop,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeInput(
        map['days'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rateInMbps: pulumi.decodeInput(map['rateInMbps'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
      stop: pulumi.decodeInput(map['stop'], pulumi.decodeString),
    );
  }
}

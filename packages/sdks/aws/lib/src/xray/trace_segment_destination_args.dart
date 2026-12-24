// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trace_segment_destination_timeouts.dart';

/// {@template pulumi_xray_trace_segment_destination_trace_segment_destination_args_doc}
/// The set of arguments for TraceSegmentDestination.
/// {@endtemplate}
/// {@macro pulumi_xray_trace_segment_destination_trace_segment_destination_args_doc}
class const TraceSegmentDestinationArgs({
  /// Destination of trace segments. Valid values: `XRay`, `CloudWatchLogs`.
  required final pulumi.Input<String> destination,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<TraceSegmentDestinationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TraceSegmentDestinationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TraceSegmentDestinationTimeouts.fromMap,
      ),
    );
  }
}

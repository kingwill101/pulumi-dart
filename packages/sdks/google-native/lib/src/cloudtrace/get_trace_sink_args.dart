// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudtrace_v2beta1_get_trace_sink_args_doc}
/// Arguments for getTraceSink.
/// {@endtemplate}
/// {@macro pulumi_cloudtrace_v2beta1_get_trace_sink_args_doc}
class const GetTraceSinkArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> traceSinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'traceSinkId': traceSinkId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      traceSinkId: pulumi.decodeInput(map['traceSinkId'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_sink_args_doc}
/// Arguments for getSink.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_sink_args_doc}
class const GetSinkArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'sinkId': sinkId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sinkId: pulumi.decodeInput(map['sinkId'], pulumi.decodeString),
    );
  }
}

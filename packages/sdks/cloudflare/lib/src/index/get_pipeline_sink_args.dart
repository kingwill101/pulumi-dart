// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_sink_filter.dart';

/// {@template pulumi_index_get_pipeline_sink_get_pipeline_sink_args_doc}
/// Arguments for getPipelineSink.
/// {@endtemplate}
/// {@macro pulumi_index_get_pipeline_sink_get_pipeline_sink_args_doc}
class const GetPipelineSinkArgs({
  /// Specifies the public ID of the account.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetPipelineSinkFilter?>? filter,

  /// Specifies the publid ID of the sink.
  final pulumi.Input<String?>? sinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetPipelineSinkFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'sinkId': ?sinkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetPipelineSinkFilter.fromMap,
      ),
      sinkId: pulumi.decodeOptionalInput(map['sinkId'], pulumi.decodeString),
    );
  }
}

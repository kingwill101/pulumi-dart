// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pipeline_stream_filter.dart';

/// {@template pulumi_index_get_pipeline_stream_get_pipeline_stream_args_doc}
/// Arguments for getPipelineStream.
/// {@endtemplate}
/// {@macro pulumi_index_get_pipeline_stream_get_pipeline_stream_args_doc}
class const GetPipelineStreamArgs({
  /// Specifies the public ID of the account.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetPipelineStreamFilter?>? filter,

  /// Specifies the public ID of the stream.
  final pulumi.Input<String?>? streamId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetPipelineStreamFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'streamId': ?streamId,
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
        GetPipelineStreamFilter.fromMap,
      ),
      streamId: pulumi.decodeOptionalInput(
        map['streamId'],
        pulumi.decodeString,
      ),
    );
  }
}

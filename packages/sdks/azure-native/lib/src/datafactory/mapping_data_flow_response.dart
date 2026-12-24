// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_flow_folder_response.dart';
import 'data_flow_sink_response.dart';
import 'data_flow_source_response.dart';
import 'transformation_response.dart';

/// Mapping data flow.
class const MappingDataFlowResponse({
  /// List of tags that can be used for describing the data flow.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The description of the data flow.
  final pulumi.Input<String?>? description,

  /// The folder that this data flow is in. If not specified, Data flow will appear at the root level.
  final pulumi.Input<DataFlowFolderResponse?>? folder,

  /// DataFlow script.
  final pulumi.Input<String?>? script,

  /// Data flow script lines.
  final pulumi.Input<List<String>?>? scriptLines,

  /// List of sinks in data flow.
  final pulumi.Input<List<DataFlowSinkResponse>?>? sinks,

  /// List of sources in data flow.
  final pulumi.Input<List<DataFlowSourceResponse>?>? sources,

  /// List of transformations in data flow.
  final pulumi.Input<List<TransformationResponse>?>? transformations_,

  /// Type of data flow.
  /// Expected value is 'MappingDataFlow'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'description': ?description,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowFolderResponse,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'script': ?script,
      'scriptLines': ?scriptLines,
      'sinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataFlowSinkResponse>,
            List<Map<String, dynamic>>
          >(
            sinks,
            (value) =>
                pulumi.Input.encodeList<
                  DataFlowSinkResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataFlowSourceResponse>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  DataFlowSourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TransformationResponse>,
            List<Map<String, dynamic>>
          >(
            transformations_,
            (value) =>
                pulumi.Input.encodeList<
                  TransformationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        DataFlowFolderResponse.fromMap,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      scriptLines: pulumi.decodeOptionalInput(
        map['scriptLines'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sinks: pulumi.decodeOptionalInput(
        map['sinks'],
        (value) => pulumi.decodeObjectList(value, DataFlowSinkResponse.fromMap),
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, DataFlowSourceResponse.fromMap),
      ),
      transformations_: pulumi.decodeOptionalInput(
        map['transformations'],
        (value) =>
            pulumi.decodeObjectList(value, TransformationResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

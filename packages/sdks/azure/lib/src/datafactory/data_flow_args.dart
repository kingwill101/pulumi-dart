// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_flow_sink.dart';
import 'data_flow_source.dart';
import 'data_flow_transformation.dart';

/// {@template pulumi_datafactory_data_flow_data_flow_args_doc}
/// The set of arguments for DataFlow.
/// {@endtemplate}
/// {@macro pulumi_datafactory_data_flow_data_flow_args_doc}
class const DataFlowArgs({
  /// List of tags that can be used for describing the Data Factory Data Flow.
  final pulumi.Input<List<String>?>? annotations,

  /// The ID of Data Factory in which to associate the Data Flow with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Data Flow.
  final pulumi.Input<String?>? description,

  /// The folder that this Data Flow is in. If not specified, the Data Flow will appear at the root level.
  final pulumi.Input<String?>? folder,

  /// Specifies the name of the Data Factory Data Flow. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The script for the Data Factory Data Flow.
  final pulumi.Input<String?>? script,

  /// The script lines for the Data Factory Data Flow.
  final pulumi.Input<List<String>?>? scriptLines,

  /// One or more `sink` blocks as defined below.
  required final pulumi.Input<List<DataFlowSink>> sinks,

  /// One or more `source` blocks as defined below.
  required final pulumi.Input<List<DataFlowSource>> sources,

  /// One or more `transformation` blocks as defined below.
  final pulumi.Input<List<DataFlowTransformation>?>? transformations_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'folder': ?folder,
      'name': ?name,
      'script': ?script,
      'scriptLines': ?scriptLines,
      'sinks':
          pulumi.Input.mapInputValue<
            List<DataFlowSink>,
            List<Map<String, dynamic>>
          >(
            sinks,
            (value) =>
                pulumi.Input.encodeList<DataFlowSink, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sources':
          pulumi.Input.mapInputValue<
            List<DataFlowSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<DataFlowSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'transformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataFlowTransformation>,
            List<Map<String, dynamic>>
          >(
            transformations_,
            (value) =>
                pulumi.Input.encodeList<
                  DataFlowTransformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      scriptLines: pulumi.decodeOptionalInput(
        map['scriptLines'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sinks: pulumi.decodeInput(
        map['sinks'],
        (value) => pulumi.decodeObjectList(value, DataFlowSink.fromMap),
      ),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, DataFlowSource.fromMap),
      ),
      transformations_: pulumi.decodeOptionalInput(
        map['transformations'],
        (value) =>
            pulumi.decodeObjectList(value, DataFlowTransformation.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_output_args_doc}
/// The set of arguments for Output.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_output_args_doc}
class const OutputArgs({
  /// Describes the data source that output will be written to. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// The name of the streaming job.
  required final pulumi.Input<String> jobName,

  /// Resource name
  final pulumi.Input<String?>? name,

  /// The name of the output.
  final pulumi.Input<String?>? outputName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// The size window to constrain a Stream Analytics output to.
  final pulumi.Input<int?>? sizeWindow,

  /// The time frame for filtering Stream Analytics job outputs.
  final pulumi.Input<String?>? timeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasource': ?datasource,
      'jobName': jobName,
      'name': ?name,
      'outputName': ?outputName,
      'resourceGroupName': resourceGroupName,
      'serialization': ?serialization,
      'sizeWindow': ?sizeWindow,
      'timeWindow': ?timeWindow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputName: pulumi.decodeOptionalInput(
        map['outputName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeOptionalInput(
        map['serialization'],
        (value) => value,
      ),
      sizeWindow: pulumi.decodeOptionalInput(
        map['sizeWindow'],
        pulumi.decodeInt,
      ),
      timeWindow: pulumi.decodeOptionalInput(
        map['timeWindow'],
        pulumi.decodeString,
      ),
    );
  }
}

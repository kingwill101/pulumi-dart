// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_output_function_output_function_args_doc}
/// The set of arguments for OutputFunction.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_output_function_output_function_args_doc}
class const OutputFunctionArgs({
  /// The API key for the Function.
  required final pulumi.Input<String> apiKey,

  /// The maximum number of events in each batch that's sent to the function. Defaults to `100`.
  final pulumi.Input<int?>? batchMaxCount,

  /// The maximum batch size in bytes that's sent to the function. Defaults to `262144` (256 kB).
  final pulumi.Input<int?>? batchMaxInBytes,

  /// The name of the Function App.
  required final pulumi.Input<String> functionApp,

  /// The name of the function in the Function App.
  required final pulumi.Input<String> functionName,

  /// The name which should be used for this Stream Analytics Output. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Stream Analytics Output should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Stream Analytics Job. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'batchMaxCount': ?batchMaxCount,
      'batchMaxInBytes': ?batchMaxInBytes,
      'functionApp': functionApp,
      'functionName': functionName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'streamAnalyticsJobName': streamAnalyticsJobName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      batchMaxCount: pulumi.decodeOptionalInput(
        map['batchMaxCount'],
        pulumi.decodeInt,
      ),
      batchMaxInBytes: pulumi.decodeOptionalInput(
        map['batchMaxInBytes'],
        pulumi.decodeInt,
      ),
      functionApp: pulumi.decodeInput(map['functionApp'], pulumi.decodeString),
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobName: pulumi.decodeInput(
        map['streamAnalyticsJobName'],
        pulumi.decodeString,
      ),
    );
  }
}

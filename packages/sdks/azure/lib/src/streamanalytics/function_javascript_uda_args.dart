// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_javascript_uda_input.dart';
import 'function_javascript_uda_output.dart';

/// {@template pulumi_streamanalytics_function_javascript_uda_function_javascript_uda_args_doc}
/// The set of arguments for FunctionJavascriptUda.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_function_javascript_uda_function_javascript_uda_args_doc}
class const FunctionJavascriptUdaArgs({
  /// One or more `input` blocks as defined below.
  required final pulumi.Input<List<FunctionJavascriptUdaInput>> inputs,

  /// The name of the JavaScript UDA Function. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// An `output` block as defined below.
  required final pulumi.Input<FunctionJavascriptUdaOutput> output,

  /// The JavaScript of this UDA Function.
  required final pulumi.Input<String> script,

  /// The resource ID of the Stream Analytics Job where this Function should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs':
          pulumi.Input.mapInputValue<
            List<FunctionJavascriptUdaInput>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionJavascriptUdaInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'output':
          pulumi.Input.mapInputValue<
            FunctionJavascriptUdaOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'script': script,
      'streamAnalyticsJobId': streamAnalyticsJobId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputs: pulumi.decodeInput(
        map['inputs'],
        (value) =>
            pulumi.decodeObjectList(value, FunctionJavascriptUdaInput.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      output: pulumi.decodeObjectInput(
        map['output'],
        FunctionJavascriptUdaOutput.fromMap,
      ),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
      streamAnalyticsJobId: pulumi.decodeInput(
        map['streamAnalyticsJobId'],
        pulumi.decodeString,
      ),
    );
  }
}

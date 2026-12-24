// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_java_script_udfinput.dart';
import 'function_java_script_udfoutput.dart';

/// {@template pulumi_streamanalytics_function_java_script_udf_function_java_script_udfargs_doc}
/// The set of arguments for FunctionJavaScriptUDF.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_function_java_script_udf_function_java_script_udfargs_doc}
class const FunctionJavaScriptUDFArgs({
  /// One or more `input` blocks as defined below.
  required final pulumi.Input<List<FunctionJavaScriptUDFInput>> inputs,

  /// The name of the JavaScript UDF Function. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// An `output` blocks as defined below.
  required final pulumi.Input<FunctionJavaScriptUDFOutput> output,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The JavaScript of this UDF Function.
  required final pulumi.Input<String> script,

  /// The name of the Stream Analytics Job where this Function should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs':
          pulumi.Input.mapInputValue<
            List<FunctionJavaScriptUDFInput>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionJavaScriptUDFInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'output':
          pulumi.Input.mapInputValue<
            FunctionJavaScriptUDFOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'script': script,
      'streamAnalyticsJobName': streamAnalyticsJobName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputs: pulumi.decodeInput(
        map['inputs'],
        (value) =>
            pulumi.decodeObjectList(value, FunctionJavaScriptUDFInput.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      output: pulumi.decodeObjectInput(
        map['output'],
        FunctionJavaScriptUDFOutput.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
      streamAnalyticsJobName: pulumi.decodeInput(
        map['streamAnalyticsJobName'],
        pulumi.decodeString,
      ),
    );
  }
}

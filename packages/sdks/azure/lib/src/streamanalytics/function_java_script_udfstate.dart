// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_java_script_udfinput.dart';
import 'function_java_script_udfoutput.dart';

/// Input properties used for looking up and filtering FunctionJavaScriptUDF resources.
class const FunctionJavaScriptUDFState({
  /// One or more `input` blocks as defined below.
  final pulumi.Input<List<FunctionJavaScriptUDFInput>?>? inputs,

  /// The name of the JavaScript UDF Function. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// An `output` blocks as defined below.
  final pulumi.Input<FunctionJavaScriptUDFOutput?>? output,

  /// The name of the Resource Group where the Stream Analytics Job exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The JavaScript of this UDF Function.
  final pulumi.Input<String?>? script,

  /// The name of the Stream Analytics Job where this Function should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? streamAnalyticsJobName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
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
          ?pulumi.Input.mapOptionalInputValue<
            FunctionJavaScriptUDFOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'script': ?script,
      'streamAnalyticsJobName': ?streamAnalyticsJobName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) =>
            pulumi.decodeObjectList(value, FunctionJavaScriptUDFInput.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        FunctionJavaScriptUDFOutput.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      streamAnalyticsJobName: pulumi.decodeOptionalInput(
        map['streamAnalyticsJobName'],
        pulumi.decodeString,
      ),
    );
  }
}

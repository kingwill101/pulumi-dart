import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_machine_learning_web_service_function_binding.dart';
import 'function_input.dart';
import 'function_output.dart';
import 'java_script_function_binding.dart';

/// The properties that are associated with a scalar function.
class const ScalarFunctionProperties({
  /// The physical binding of the function. For example, in the Azure Machine Learning web service’s case, this describes the endpoint.
  final pulumi.Input<dynamic>? binding,
  final pulumi.Input<List<FunctionInput>?>? inputs,

  /// Describes the output of a function.
  final pulumi.Input<FunctionOutput?>? output,

  /// Indicates the type of function.
  /// Expected value is 'Scalar'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [binding].
  pulumi.Output<ScalarFunctionPropertiesBindingUnion?>? get bindingValue =>
      switch (binding) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ScalarFunctionPropertiesBindingUnion?>(
            input,
            (value) => value == null
                ? null
                : ScalarFunctionPropertiesBindingUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binding': ?binding,
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionInput>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<FunctionInput, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionOutput,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binding: pulumi.decodeOptionalInput(map['binding'], (value) => value),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeObjectList(value, FunctionInput.fromMap),
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        FunctionOutput.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ScalarFunctionPropertiesBindingUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScalarFunctionPropertiesBindingUnion item => item,
    AzureMachineLearningWebServiceFunctionBinding item =>
      ScalarFunctionPropertiesBindingUnionAsAzureMachineLearningWebServiceFunctionBinding(
        item,
      ),
    JavaScriptFunctionBinding item =>
      ScalarFunctionPropertiesBindingUnionAsJavaScriptFunctionBinding(item),
    Map map => pulumi.decodeObject(
      map,
      ScalarFunctionPropertiesBindingUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ScalarFunctionPropertiesBindingUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Microsoft.MachineLearning/WebService' =>
      ScalarFunctionPropertiesBindingUnionAsAzureMachineLearningWebServiceFunctionBinding(
        AzureMachineLearningWebServiceFunctionBinding.fromMap(map),
      ),
    'Microsoft.StreamAnalytics/JavascriptUdf' =>
      ScalarFunctionPropertiesBindingUnionAsJavaScriptFunctionBinding(
        JavaScriptFunctionBinding.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ScalarFunctionPropertiesBindingUnion discriminator',
    ),
  };
}

final class const ScalarFunctionPropertiesBindingUnionAsAzureMachineLearningWebServiceFunctionBinding(
  final AzureMachineLearningWebServiceFunctionBinding value,
) extends ScalarFunctionPropertiesBindingUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.MachineLearning/WebService',
    ...value.toMap(),
  };
}

final class const ScalarFunctionPropertiesBindingUnionAsJavaScriptFunctionBinding(
  final JavaScriptFunctionBinding value,
) extends ScalarFunctionPropertiesBindingUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.StreamAnalytics/JavascriptUdf',
    ...value.toMap(),
  };
}

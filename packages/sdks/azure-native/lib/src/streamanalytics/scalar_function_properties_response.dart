import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_machine_learning_web_service_function_binding_response.dart';
import 'function_input_response.dart';
import 'function_output_response.dart';
import 'java_script_function_binding_response.dart';

/// The properties that are associated with a scalar function.
class const ScalarFunctionPropertiesResponse({
  /// The physical binding of the function. For example, in the Azure Machine Learning web service’s case, this describes the endpoint.
  final pulumi.Input<dynamic>? binding,

  /// The current entity tag for the function. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  required final pulumi.Input<String> etag,
  final pulumi.Input<List<FunctionInputResponse>?>? inputs,

  /// Describes the output of a function.
  final pulumi.Input<FunctionOutputResponse?>? output,

  /// Indicates the type of function.
  /// Expected value is 'Scalar'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [binding].
  pulumi.Output<ScalarFunctionPropertiesResponseBindingUnion?>?
  get bindingValue => switch (binding) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ScalarFunctionPropertiesResponseBindingUnion?>(
        input,
        (value) => value == null
            ? null
            : ScalarFunctionPropertiesResponseBindingUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binding': ?binding,
      'etag': etag,
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionInputResponse>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionInputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'output':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionOutputResponse,
            Map<String, dynamic>
          >(output, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binding: pulumi.decodeOptionalInput(map['binding'], (value) => value),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) =>
            pulumi.decodeObjectList(value, FunctionInputResponse.fromMap),
      ),
      output: pulumi.decodeOptionalObjectInput(
        map['output'],
        FunctionOutputResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ScalarFunctionPropertiesResponseBindingUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ScalarFunctionPropertiesResponseBindingUnion item => item,
    AzureMachineLearningWebServiceFunctionBindingResponse item =>
      ScalarFunctionPropertiesResponseBindingUnionAsAzureMachineLearningWebServiceFunctionBindingResponse(
        item,
      ),
    JavaScriptFunctionBindingResponse item =>
      ScalarFunctionPropertiesResponseBindingUnionAsJavaScriptFunctionBindingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ScalarFunctionPropertiesResponseBindingUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ScalarFunctionPropertiesResponseBindingUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Microsoft.MachineLearning/WebService' =>
      ScalarFunctionPropertiesResponseBindingUnionAsAzureMachineLearningWebServiceFunctionBindingResponse(
        AzureMachineLearningWebServiceFunctionBindingResponse.fromMap(map),
      ),
    'Microsoft.StreamAnalytics/JavascriptUdf' =>
      ScalarFunctionPropertiesResponseBindingUnionAsJavaScriptFunctionBindingResponse(
        JavaScriptFunctionBindingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ScalarFunctionPropertiesResponseBindingUnion discriminator',
    ),
  };
}

final class const ScalarFunctionPropertiesResponseBindingUnionAsAzureMachineLearningWebServiceFunctionBindingResponse(
  final AzureMachineLearningWebServiceFunctionBindingResponse value,
) extends ScalarFunctionPropertiesResponseBindingUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.MachineLearning/WebService',
    ...value.toMap(),
  };
}

final class const ScalarFunctionPropertiesResponseBindingUnionAsJavaScriptFunctionBindingResponse(
  final JavaScriptFunctionBindingResponse value,
) extends ScalarFunctionPropertiesResponseBindingUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.StreamAnalytics/JavascriptUdf',
    ...value.toMap(),
  };
}

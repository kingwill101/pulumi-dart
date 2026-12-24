import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_machine_learning_web_service_function_binding_response.dart';
import 'function_input_response.dart';
import 'function_output_response.dart';
import 'java_script_function_binding_response.dart';

/// The properties that are associated with an aggregate function.
class const AggregateFunctionPropertiesResponse({
  /// The physical binding of the function. For example, in the Azure Machine Learning web service’s case, this describes the endpoint.
  final pulumi.Input<dynamic>? binding,

  /// The current entity tag for the function. This is an opaque string. You can use it to detect whether the resource has changed between requests. You can also use it in the If-Match or If-None-Match headers for write operations for optimistic concurrency.
  required final pulumi.Input<String> etag,
  final pulumi.Input<List<FunctionInputResponse>?>? inputs,

  /// Describes the output of a function.
  final pulumi.Input<FunctionOutputResponse?>? output,

  /// Indicates the type of function.
  /// Expected value is 'Aggregate'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [binding].
  pulumi.Output<AggregateFunctionPropertiesResponseBindingUnion?>?
  get bindingValue => switch (binding) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AggregateFunctionPropertiesResponseBindingUnion?>(
        input,
        (value) => value == null
            ? null
            : AggregateFunctionPropertiesResponseBindingUnion.fromValue(value),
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
sealed class AggregateFunctionPropertiesResponseBindingUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AggregateFunctionPropertiesResponseBindingUnion item => item,
    AzureMachineLearningWebServiceFunctionBindingResponse item =>
      AggregateFunctionPropertiesResponseBindingUnionAsAzureMachineLearningWebServiceFunctionBindingResponse(
        item,
      ),
    JavaScriptFunctionBindingResponse item =>
      AggregateFunctionPropertiesResponseBindingUnionAsJavaScriptFunctionBindingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AggregateFunctionPropertiesResponseBindingUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AggregateFunctionPropertiesResponseBindingUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Microsoft.MachineLearning/WebService' =>
      AggregateFunctionPropertiesResponseBindingUnionAsAzureMachineLearningWebServiceFunctionBindingResponse(
        AzureMachineLearningWebServiceFunctionBindingResponse.fromMap(map),
      ),
    'Microsoft.StreamAnalytics/JavascriptUdf' =>
      AggregateFunctionPropertiesResponseBindingUnionAsJavaScriptFunctionBindingResponse(
        JavaScriptFunctionBindingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AggregateFunctionPropertiesResponseBindingUnion discriminator',
    ),
  };
}

final class const AggregateFunctionPropertiesResponseBindingUnionAsAzureMachineLearningWebServiceFunctionBindingResponse(
  final AzureMachineLearningWebServiceFunctionBindingResponse value,
) extends AggregateFunctionPropertiesResponseBindingUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.MachineLearning/WebService',
    ...value.toMap(),
  };
}

final class const AggregateFunctionPropertiesResponseBindingUnionAsJavaScriptFunctionBindingResponse(
  final JavaScriptFunctionBindingResponse value,
) extends AggregateFunctionPropertiesResponseBindingUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.StreamAnalytics/JavascriptUdf',
    ...value.toMap(),
  };
}

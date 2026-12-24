// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_input_response.dart';
import 'function_output_response.dart';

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

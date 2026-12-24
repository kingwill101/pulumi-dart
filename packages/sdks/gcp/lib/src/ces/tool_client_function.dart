// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_client_function_parameters.dart';
import 'tool_client_function_response.dart';

class const ToolClientFunction({
  /// The function description.
  final pulumi.Input<String?>? description,

  /// The function name.
  required final pulumi.Input<String> name,

  /// Represents a select subset of an OpenAPI 3.0 schema object.
  /// Structure is documented below.
  final pulumi.Input<ToolClientFunctionParameters?>? parameters,

  /// Represents a select subset of an OpenAPI 3.0 schema object.
  /// Structure is documented below.
  final pulumi.Input<ToolClientFunctionResponse?>? response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            ToolClientFunctionParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'response':
          ?pulumi.Input.mapOptionalInputValue<
            ToolClientFunctionResponse,
            Map<String, dynamic>
          >(response, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        ToolClientFunctionParameters.fromMap,
      ),
      response: pulumi.decodeOptionalObjectInput(
        map['response'],
        ToolClientFunctionResponse.fromMap,
      ),
    );
  }
}

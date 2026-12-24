// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_parameter_type_response.dart';

class const QueryParameterTypeStructTypesItemResponse({
  /// [Optional] Human-oriented description of the field.
  required final pulumi.Input<String> description,

  /// [Optional] The name of this field.
  required final pulumi.Input<String> name,

  /// [Required] The type of this field.
  required final pulumi.Input<QueryParameterTypeResponse> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'name': name,
      'type':
          pulumi.Input.mapInputValue<
            QueryParameterTypeResponse,
            Map<String, dynamic>
          >(type, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeObjectInput(
        map['type'],
        QueryParameterTypeResponse.fromMap,
      ),
    );
  }
}

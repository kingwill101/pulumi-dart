// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_parameter_type.dart';

class const QueryParameterTypeStructTypesItem({
  /// [Optional] Human-oriented description of the field.
  final pulumi.Input<String?>? description,

  /// [Optional] The name of this field.
  final pulumi.Input<String?>? name,

  /// [Required] The type of this field.
  final pulumi.Input<QueryParameterType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            QueryParameterType,
            Map<String, dynamic>
          >(type, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalObjectInput(
        map['type'],
        QueryParameterType.fromMap,
      ),
    );
  }
}

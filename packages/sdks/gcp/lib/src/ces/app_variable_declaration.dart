// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_variable_declaration_schema.dart';

class const AppVariableDeclaration({
  /// The description of the variable.
  required final pulumi.Input<String> description,

  /// The name of the variable. The name must start with a letter or underscore
  /// and contain only letters, numbers, or underscores.
  required final pulumi.Input<String> name,

  /// Represents a select subset of an OpenAPI 3.0 schema object.
  /// Structure is documented below.
  required final pulumi.Input<AppVariableDeclarationSchema> schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'name': name,
      'schema':
          pulumi.Input.mapInputValue<
            AppVariableDeclarationSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        AppVariableDeclarationSchema.fromMap,
      ),
    );
  }
}

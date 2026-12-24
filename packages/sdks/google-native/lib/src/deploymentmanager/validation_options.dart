// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'validation_options_schema_validation.dart';
import 'validation_options_undeclared_properties.dart';

/// Options for how to validate and process properties on a resource.
class const ValidationOptions({
  /// Customize how deployment manager will validate the resource against schema errors.
  final pulumi.Input<ValidationOptionsSchemaValidation?>? schemaValidation,

  /// Specify what to do with extra properties when executing a request.
  final pulumi.Input<ValidationOptionsUndeclaredProperties?>?
  undeclaredProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaValidation':
          ?pulumi.Input.mapOptionalInputValue<
            ValidationOptionsSchemaValidation,
            String
          >(schemaValidation, (value) => value.wireValue),
      'undeclaredProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ValidationOptionsUndeclaredProperties,
            String
          >(undeclaredProperties, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaValidation: pulumi.decodeEnumOptionalInput(
        map['schemaValidation'],
        ValidationOptionsSchemaValidation.fromValue,
      ),
      undeclaredProperties: pulumi.decodeEnumOptionalInput(
        map['undeclaredProperties'],
        ValidationOptionsUndeclaredProperties.fromValue,
      ),
    );
  }
}

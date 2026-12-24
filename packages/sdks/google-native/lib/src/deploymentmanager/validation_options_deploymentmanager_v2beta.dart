// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'validation_options_schema_validation_deploymentmanager_v2beta.dart';
import 'validation_options_undeclared_properties_deploymentmanager_v2beta.dart';

/// Options for how to validate and process properties on a resource.
class const ValidationOptionsDeploymentmanagerV2beta({
  /// Customize how deployment manager will validate the resource against schema errors.
  final pulumi.Input<ValidationOptionsSchemaValidationDeploymentmanagerV2beta?>?
  schemaValidation,

  /// Specify what to do with extra properties when executing a request.
  final pulumi.Input<
    ValidationOptionsUndeclaredPropertiesDeploymentmanagerV2beta?
  >?
  undeclaredProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schemaValidation':
          ?pulumi.Input.mapOptionalInputValue<
            ValidationOptionsSchemaValidationDeploymentmanagerV2beta,
            String
          >(schemaValidation, (value) => value.wireValue),
      'undeclaredProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ValidationOptionsUndeclaredPropertiesDeploymentmanagerV2beta,
            String
          >(undeclaredProperties, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schemaValidation: pulumi.decodeEnumOptionalInput(
        map['schemaValidation'],
        ValidationOptionsSchemaValidationDeploymentmanagerV2beta.fromValue,
      ),
      undeclaredProperties: pulumi.decodeEnumOptionalInput(
        map['undeclaredProperties'],
        ValidationOptionsUndeclaredPropertiesDeploymentmanagerV2beta.fromValue,
      ),
    );
  }
}

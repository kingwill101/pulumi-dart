// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jsonschema_props_patch.dart';

/// CustomResourceValidation is a list of validation methods for CustomResources.
class const CustomResourceValidationPatch({
  /// openAPIV3Schema is the OpenAPI v3 schema to use for validation and pruning.
  final pulumi.Input<JSONSchemaPropsPatch?>? openAPIV3Schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'openAPIV3Schema':
          ?pulumi.Input.mapOptionalInputValue<
            JSONSchemaPropsPatch,
            Map<String, dynamic>
          >(openAPIV3Schema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      openAPIV3Schema: pulumi.decodeOptionalObjectInput(
        map['openAPIV3Schema'],
        JSONSchemaPropsPatch.fromMap,
      ),
    );
  }
}

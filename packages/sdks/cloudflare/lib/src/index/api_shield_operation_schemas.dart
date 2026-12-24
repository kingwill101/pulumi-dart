// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_shield_operation_schemas_learned.dart';
import 'api_shield_operation_schemas_uploaded.dart';

class const ApiShieldOperationSchemas({
  /// An OpenAPI operation object fragment containing schema information for an operation. May include parameter definitions, request body specifications, and a component schema extension.
  final pulumi.Input<ApiShieldOperationSchemasLearned?>? learned,

  /// An OpenAPI operation object fragment containing schema information for an operation. May include parameter definitions, request body specifications, and a component schema extension.
  final pulumi.Input<ApiShieldOperationSchemasUploaded?>? uploaded,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'learned':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationSchemasLearned,
            Map<String, dynamic>
          >(learned, (value) => value.toMap()),
      'uploaded':
          ?pulumi.Input.mapOptionalInputValue<
            ApiShieldOperationSchemasUploaded,
            Map<String, dynamic>
          >(uploaded, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      learned: pulumi.decodeOptionalObjectInput(
        map['learned'],
        ApiShieldOperationSchemasLearned.fromMap,
      ),
      uploaded: pulumi.decodeOptionalObjectInput(
        map['uploaded'],
        ApiShieldOperationSchemasUploaded.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_shield_operation_schemas_learned.dart';
import 'get_api_shield_operation_schemas_uploaded.dart';

class const GetApiShieldOperationSchemas({
  /// An OpenAPI operation object fragment containing schema information for an operation. May include parameter definitions, request body specifications, and a component schema extension.
  required final pulumi.Input<GetApiShieldOperationSchemasLearned> learned,

  /// An OpenAPI operation object fragment containing schema information for an operation. May include parameter definitions, request body specifications, and a component schema extension.
  required final pulumi.Input<GetApiShieldOperationSchemasUploaded> uploaded,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'learned':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationSchemasLearned,
            Map<String, dynamic>
          >(learned, (value) => value.toMap()),
      'uploaded':
          pulumi.Input.mapInputValue<
            GetApiShieldOperationSchemasUploaded,
            Map<String, dynamic>
          >(uploaded, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      learned: pulumi.decodeObjectInput(
        map['learned'],
        GetApiShieldOperationSchemasLearned.fromMap,
      ),
      uploaded: pulumi.decodeObjectInput(
        map['uploaded'],
        GetApiShieldOperationSchemasUploaded.fromMap,
      ),
    );
  }
}

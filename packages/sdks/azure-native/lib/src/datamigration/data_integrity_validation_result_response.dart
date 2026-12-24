// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'validation_error_response.dart';

/// Results for checksum based Data Integrity validation results
class const DataIntegrityValidationResultResponse({
  /// List of failed table names of source and target pair
  final pulumi.Input<Map<String, String>?>? failedObjects,

  /// List of errors that happened while performing data integrity validation
  final pulumi.Input<ValidationErrorResponse?>? validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failedObjects': ?failedObjects,
      'validationErrors':
          ?pulumi.Input.mapOptionalInputValue<
            ValidationErrorResponse,
            Map<String, dynamic>
          >(validationErrors, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedObjects: pulumi.decodeOptionalInput(
        map['failedObjects'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validationErrors: pulumi.decodeOptionalObjectInput(
        map['validationErrors'],
        ValidationErrorResponse.fromMap,
      ),
    );
  }
}

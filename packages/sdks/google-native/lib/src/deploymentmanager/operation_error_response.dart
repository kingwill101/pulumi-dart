// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'operation_error_errors_item_response.dart';

/// [Output Only] If errors are generated during processing of the operation, this field will be populated.
class const OperationErrorResponse({
  /// The array of errors encountered while processing this operation.
  required final pulumi.Input<List<OperationErrorErrorsItemResponse>> errors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          pulumi.Input.mapInputValue<
            List<OperationErrorErrorsItemResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  OperationErrorErrorsItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          OperationErrorErrorsItemResponse.fromMap,
        ),
      ),
    );
  }
}

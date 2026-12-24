// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'operation_error_errors_item_response_deploymentmanager_v2beta.dart';

/// [Output Only] If errors are generated during processing of the operation, this field will be populated.
class const OperationErrorResponseDeploymentmanagerV2beta({
  /// The array of errors encountered while processing this operation.
  required final pulumi.Input<
    List<OperationErrorErrorsItemResponseDeploymentmanagerV2beta>
  >
  errors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          pulumi.Input.mapInputValue<
            List<OperationErrorErrorsItemResponseDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  OperationErrorErrorsItemResponseDeploymentmanagerV2beta,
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
          OperationErrorErrorsItemResponseDeploymentmanagerV2beta.fromMap,
        ),
      ),
    );
  }
}

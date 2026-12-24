// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'operation_warnings_item_data_item_response_deploymentmanager_v2beta.dart';

class const OperationWarningsItemResponseDeploymentmanagerV2beta({
  /// A warning code, if applicable. For example, Compute Engine returns NO_RESULTS_ON_PAGE if there are no results in the response.
  required final pulumi.Input<String> code,

  /// Metadata about this warning in key: value format. For example: "data": [ { "key": "scope", "value": "zones/us-east1-d" }
  required final pulumi.Input<
    List<OperationWarningsItemDataItemResponseDeploymentmanagerV2beta>
  >
  data,

  /// A human-readable description of the warning code.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'data':
          pulumi.Input.mapInputValue<
            List<OperationWarningsItemDataItemResponseDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            data,
            (value) =>
                pulumi.Input.encodeList<
                  OperationWarningsItemDataItemResponseDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      data: pulumi.decodeInput(
        map['data'],
        (value) => pulumi.decodeObjectList(
          value,
          OperationWarningsItemDataItemResponseDeploymentmanagerV2beta.fromMap,
        ),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}

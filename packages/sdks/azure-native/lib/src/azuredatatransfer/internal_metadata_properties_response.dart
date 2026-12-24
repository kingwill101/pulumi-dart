// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'operation_status_properties_response.dart';

/// Internal metadata of the connection inside pipeline.
class const InternalMetadataPropertiesResponse({
  /// Operation status associated with the last patch request
  final pulumi.Input<OperationStatusPropertiesResponse?>? operationStatus,

  /// User that last set the approved status for this connection
  required final pulumi.Input<String> statusSetBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationStatus':
          ?pulumi.Input.mapOptionalInputValue<
            OperationStatusPropertiesResponse,
            Map<String, dynamic>
          >(operationStatus, (value) => value.toMap()),
      'statusSetBy': statusSetBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationStatus: pulumi.decodeOptionalObjectInput(
        map['operationStatus'],
        OperationStatusPropertiesResponse.fromMap,
      ),
      statusSetBy: pulumi.decodeInput(map['statusSetBy'], pulumi.decodeString),
    );
  }
}

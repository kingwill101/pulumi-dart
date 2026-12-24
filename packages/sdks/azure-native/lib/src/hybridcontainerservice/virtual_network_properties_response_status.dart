// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_properties_response_operation_status.dart';

/// Status of the virtual network resource
class const VirtualNetworkPropertiesResponseStatus({
  /// The detailed status of the long running operation.
  final pulumi.Input<VirtualNetworkPropertiesResponseOperationStatus?>?
  operationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationStatus':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkPropertiesResponseOperationStatus,
            Map<String, dynamic>
          >(operationStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationStatus: pulumi.decodeOptionalObjectInput(
        map['operationStatus'],
        VirtualNetworkPropertiesResponseOperationStatus.fromMap,
      ),
    );
  }
}

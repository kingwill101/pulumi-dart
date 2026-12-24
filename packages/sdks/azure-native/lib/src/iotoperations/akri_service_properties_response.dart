// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_service_status_response.dart';

/// AkriService properties.
class const AkriServicePropertiesResponse({
  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// The status for the service.
  required final pulumi.Input<AkriServiceStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'status':
          pulumi.Input.mapInputValue<
            AkriServiceStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        AkriServiceStatusResponse.fromMap,
      ),
    );
  }
}

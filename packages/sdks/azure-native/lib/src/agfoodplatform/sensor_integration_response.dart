// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_response_response.dart';

/// Sensor integration request model.
class const SensorIntegrationResponse({
  /// Sensor integration enable state.
  final pulumi.Input<String?>? enabled,

  /// Common error response for all Azure Resource Manager APIs to return error details for failed operations. (This also follows the OData error response format.).
  final pulumi.Input<ErrorResponseResponse?>? provisioningInfo,

  /// Sensor integration instance provisioning state.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'provisioningInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorResponseResponse,
            Map<String, dynamic>
          >(provisioningInfo, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeString),
      provisioningInfo: pulumi.decodeOptionalObjectInput(
        map['provisioningInfo'],
        ErrorResponseResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}

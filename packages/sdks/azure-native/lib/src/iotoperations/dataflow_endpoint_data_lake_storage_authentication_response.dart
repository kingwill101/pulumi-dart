// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_endpoint_authentication_access_token_response.dart';
import 'dataflow_endpoint_authentication_system_assigned_managed_identity_response.dart';
import 'dataflow_endpoint_authentication_user_assigned_managed_identity_response.dart';

/// Azure Data Lake endpoint Authentication properties.  NOTE Enum - Only one method is supported for one entry
class const DataflowEndpointDataLakeStorageAuthenticationResponse({
  /// SAS token authentication.
  final pulumi.Input<DataflowEndpointAuthenticationAccessTokenResponse?>?
  accessTokenSettings,

  /// Mode of Authentication.
  required final pulumi.Input<String> method,

  /// System-assigned managed identity authentication.
  final pulumi.Input<
    DataflowEndpointAuthenticationSystemAssignedManagedIdentityResponse?
  >?
  systemAssignedManagedIdentitySettings,

  /// User-assigned managed identity authentication.
  final pulumi.Input<
    DataflowEndpointAuthenticationUserAssignedManagedIdentityResponse?
  >?
  userAssignedManagedIdentitySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationAccessTokenResponse,
            Map<String, dynamic>
          >(accessTokenSettings, (value) => value.toMap()),
      'method': method,
      'systemAssignedManagedIdentitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationSystemAssignedManagedIdentityResponse,
            Map<String, dynamic>
          >(systemAssignedManagedIdentitySettings, (value) => value.toMap()),
      'userAssignedManagedIdentitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationUserAssignedManagedIdentityResponse,
            Map<String, dynamic>
          >(userAssignedManagedIdentitySettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenSettings: pulumi.decodeOptionalObjectInput(
        map['accessTokenSettings'],
        DataflowEndpointAuthenticationAccessTokenResponse.fromMap,
      ),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      systemAssignedManagedIdentitySettings: pulumi.decodeOptionalObjectInput(
        map['systemAssignedManagedIdentitySettings'],
        DataflowEndpointAuthenticationSystemAssignedManagedIdentityResponse
            .fromMap,
      ),
      userAssignedManagedIdentitySettings: pulumi.decodeOptionalObjectInput(
        map['userAssignedManagedIdentitySettings'],
        DataflowEndpointAuthenticationUserAssignedManagedIdentityResponse
            .fromMap,
      ),
    );
  }
}

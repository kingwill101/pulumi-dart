// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_endpoint_authentication_service_account_token.dart';
import 'dataflow_endpoint_authentication_system_assigned_managed_identity.dart';
import 'dataflow_endpoint_authentication_user_assigned_managed_identity.dart';
import 'dataflow_endpoint_authentication_x509.dart';

/// Mqtt endpoint Authentication properties. NOTE - only authentication property is allowed per entry.
class const DataflowEndpointMqttAuthentication({
  /// Mode of Authentication.
  required final pulumi.Input<dynamic> method,

  /// Kubernetes service account token authentication. Default audience if not set is aio-internal
  final pulumi.Input<DataflowEndpointAuthenticationServiceAccountToken?>?
  serviceAccountTokenSettings,

  /// System-assigned managed identity authentication.
  final pulumi.Input<
    DataflowEndpointAuthenticationSystemAssignedManagedIdentity?
  >?
  systemAssignedManagedIdentitySettings,

  /// User-assigned managed identity authentication.
  final pulumi.Input<
    DataflowEndpointAuthenticationUserAssignedManagedIdentity?
  >?
  userAssignedManagedIdentitySettings,

  /// X.509 certificate authentication.
  final pulumi.Input<DataflowEndpointAuthenticationX509?>?
  x509CertificateSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': method,
      'serviceAccountTokenSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationServiceAccountToken,
            Map<String, dynamic>
          >(serviceAccountTokenSettings, (value) => value.toMap()),
      'systemAssignedManagedIdentitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationSystemAssignedManagedIdentity,
            Map<String, dynamic>
          >(systemAssignedManagedIdentitySettings, (value) => value.toMap()),
      'userAssignedManagedIdentitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationUserAssignedManagedIdentity,
            Map<String, dynamic>
          >(userAssignedManagedIdentitySettings, (value) => value.toMap()),
      'x509CertificateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationX509,
            Map<String, dynamic>
          >(x509CertificateSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], (value) => value),
      serviceAccountTokenSettings: pulumi.decodeOptionalObjectInput(
        map['serviceAccountTokenSettings'],
        DataflowEndpointAuthenticationServiceAccountToken.fromMap,
      ),
      systemAssignedManagedIdentitySettings: pulumi.decodeOptionalObjectInput(
        map['systemAssignedManagedIdentitySettings'],
        DataflowEndpointAuthenticationSystemAssignedManagedIdentity.fromMap,
      ),
      userAssignedManagedIdentitySettings: pulumi.decodeOptionalObjectInput(
        map['userAssignedManagedIdentitySettings'],
        DataflowEndpointAuthenticationUserAssignedManagedIdentity.fromMap,
      ),
      x509CertificateSettings: pulumi.decodeOptionalObjectInput(
        map['x509CertificateSettings'],
        DataflowEndpointAuthenticationX509.fromMap,
      ),
    );
  }
}

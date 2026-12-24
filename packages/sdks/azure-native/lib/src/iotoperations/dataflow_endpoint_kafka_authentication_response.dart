// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_endpoint_authentication_sasl_response.dart';
import 'dataflow_endpoint_authentication_system_assigned_managed_identity_response.dart';
import 'dataflow_endpoint_authentication_user_assigned_managed_identity_response.dart';
import 'dataflow_endpoint_authentication_x509_response.dart';

/// Kafka endpoint Authentication properties. NOTE - only authentication property is allowed per entry
class const DataflowEndpointKafkaAuthenticationResponse({
  /// Mode of Authentication.
  required final pulumi.Input<String> method,

  /// SASL authentication.
  final pulumi.Input<DataflowEndpointAuthenticationSaslResponse?>? saslSettings,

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

  /// X.509 certificate authentication.
  final pulumi.Input<DataflowEndpointAuthenticationX509Response?>?
  x509CertificateSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': method,
      'saslSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationSaslResponse,
            Map<String, dynamic>
          >(saslSettings, (value) => value.toMap()),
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
      'x509CertificateSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationX509Response,
            Map<String, dynamic>
          >(x509CertificateSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      saslSettings: pulumi.decodeOptionalObjectInput(
        map['saslSettings'],
        DataflowEndpointAuthenticationSaslResponse.fromMap,
      ),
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
      x509CertificateSettings: pulumi.decodeOptionalObjectInput(
        map['x509CertificateSettings'],
        DataflowEndpointAuthenticationX509Response.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_endpoint_authentication_sasl.dart';
import 'dataflow_endpoint_authentication_system_assigned_managed_identity.dart';
import 'dataflow_endpoint_authentication_user_assigned_managed_identity.dart';
import 'dataflow_endpoint_authentication_x509.dart';

/// Kafka endpoint Authentication properties. NOTE - only authentication property is allowed per entry
class const DataflowEndpointKafkaAuthentication({
  /// Mode of Authentication.
  required final pulumi.Input<dynamic> method,

  /// SASL authentication.
  final pulumi.Input<DataflowEndpointAuthenticationSasl?>? saslSettings,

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
      'saslSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowEndpointAuthenticationSasl,
            Map<String, dynamic>
          >(saslSettings, (value) => value.toMap()),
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
      saslSettings: pulumi.decodeOptionalObjectInput(
        map['saslSettings'],
        DataflowEndpointAuthenticationSasl.fromMap,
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

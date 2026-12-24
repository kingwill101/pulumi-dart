// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_tls_policy_mtls_policy_client_validation_ca_certificate_provider_instance.dart';
import 'server_tls_policy_mtls_policy_client_validation_ca_grpc_endpoint.dart';

class const ServerTlsPolicyMtlsPolicyClientValidationCa({
  /// Optional if policy is to be used with Traffic Director. For external HTTPS load balancer must be empty.
  /// Defines a mechanism to provision server identity (public and private keys). Cannot be combined with allowOpen as a permissive mode that allows both plain text and TLS is not supported.
  /// Structure is documented below.
  final pulumi.Input<
    ServerTlsPolicyMtlsPolicyClientValidationCaCertificateProviderInstance?
  >?
  certificateProviderInstance,

  /// gRPC specific configuration to access the gRPC server to obtain the cert and private key.
  /// Structure is documented below.
  final pulumi.Input<ServerTlsPolicyMtlsPolicyClientValidationCaGrpcEndpoint?>?
  grpcEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateProviderInstance':
          ?pulumi.Input.mapOptionalInputValue<
            ServerTlsPolicyMtlsPolicyClientValidationCaCertificateProviderInstance,
            Map<String, dynamic>
          >(certificateProviderInstance, (value) => value.toMap()),
      'grpcEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            ServerTlsPolicyMtlsPolicyClientValidationCaGrpcEndpoint,
            Map<String, dynamic>
          >(grpcEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateProviderInstance: pulumi.decodeOptionalObjectInput(
        map['certificateProviderInstance'],
        ServerTlsPolicyMtlsPolicyClientValidationCaCertificateProviderInstance
            .fromMap,
      ),
      grpcEndpoint: pulumi.decodeOptionalObjectInput(
        map['grpcEndpoint'],
        ServerTlsPolicyMtlsPolicyClientValidationCaGrpcEndpoint.fromMap,
      ),
    );
  }
}

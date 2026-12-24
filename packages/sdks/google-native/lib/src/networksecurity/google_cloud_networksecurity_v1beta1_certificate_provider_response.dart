// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_provider_instance_response_networksecurity_v1beta1.dart';
import 'google_cloud_networksecurity_v1beta1_grpc_endpoint_response.dart';

/// Specification of certificate provider. Defines the mechanism to obtain the certificate and private key for peer to peer authentication.
class const GoogleCloudNetworksecurityV1beta1CertificateProviderResponse({
  /// The certificate provider instance specification that will be passed to the data plane, which will be used to load necessary credential information.
  required final pulumi.Input<
    CertificateProviderInstanceResponseNetworksecurityV1beta1
  >
  certificateProviderInstance,

  /// gRPC specific configuration to access the gRPC server to obtain the cert and private key.
  required final pulumi.Input<
    GoogleCloudNetworksecurityV1beta1GrpcEndpointResponse
  >
  grpcEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateProviderInstance':
          pulumi.Input.mapInputValue<
            CertificateProviderInstanceResponseNetworksecurityV1beta1,
            Map<String, dynamic>
          >(certificateProviderInstance, (value) => value.toMap()),
      'grpcEndpoint':
          pulumi.Input.mapInputValue<
            GoogleCloudNetworksecurityV1beta1GrpcEndpointResponse,
            Map<String, dynamic>
          >(grpcEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateProviderInstance: pulumi.decodeObjectInput(
        map['certificateProviderInstance'],
        CertificateProviderInstanceResponseNetworksecurityV1beta1.fromMap,
      ),
      grpcEndpoint: pulumi.decodeObjectInput(
        map['grpcEndpoint'],
        GoogleCloudNetworksecurityV1beta1GrpcEndpointResponse.fromMap,
      ),
    );
  }
}

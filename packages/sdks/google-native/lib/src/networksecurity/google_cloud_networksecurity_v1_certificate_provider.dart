// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_provider_instance.dart';
import 'google_cloud_networksecurity_v1_grpc_endpoint.dart';

/// Specification of certificate provider. Defines the mechanism to obtain the certificate and private key for peer to peer authentication.
class const GoogleCloudNetworksecurityV1CertificateProvider({
  /// The certificate provider instance specification that will be passed to the data plane, which will be used to load necessary credential information.
  final pulumi.Input<CertificateProviderInstance?>? certificateProviderInstance,

  /// gRPC specific configuration to access the gRPC server to obtain the cert and private key.
  final pulumi.Input<GoogleCloudNetworksecurityV1GrpcEndpoint?>? grpcEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateProviderInstance':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateProviderInstance,
            Map<String, dynamic>
          >(certificateProviderInstance, (value) => value.toMap()),
      'grpcEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudNetworksecurityV1GrpcEndpoint,
            Map<String, dynamic>
          >(grpcEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateProviderInstance: pulumi.decodeOptionalObjectInput(
        map['certificateProviderInstance'],
        CertificateProviderInstance.fromMap,
      ),
      grpcEndpoint: pulumi.decodeOptionalObjectInput(
        map['grpcEndpoint'],
        GoogleCloudNetworksecurityV1GrpcEndpoint.fromMap,
      ),
    );
  }
}

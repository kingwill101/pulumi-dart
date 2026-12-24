// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'x509_certificate_name_response.dart';

/// Properties of the Service Fabric Type Backend.
class const BackendServiceFabricClusterPropertiesResponse({
  /// The client certificate id for the management endpoint.
  final pulumi.Input<String?>? clientCertificateId,

  /// The client certificate thumbprint for the management endpoint. Will be ignored if certificatesIds are provided
  final pulumi.Input<String?>? clientCertificatethumbprint,

  /// The cluster management endpoint.
  required final pulumi.Input<List<String>> managementEndpoints,

  /// Maximum number of retries while attempting resolve the partition.
  final pulumi.Input<int?>? maxPartitionResolutionRetries,

  /// Thumbprints of certificates cluster management service uses for tls communication
  final pulumi.Input<List<String>?>? serverCertificateThumbprints,

  /// Server X509 Certificate Names Collection
  final pulumi.Input<List<X509CertificateNameResponse>?>? serverX509Names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificateId': ?clientCertificateId,
      'clientCertificatethumbprint': ?clientCertificatethumbprint,
      'managementEndpoints': managementEndpoints,
      'maxPartitionResolutionRetries': ?maxPartitionResolutionRetries,
      'serverCertificateThumbprints': ?serverCertificateThumbprints,
      'serverX509Names':
          ?pulumi.Input.mapOptionalInputValue<
            List<X509CertificateNameResponse>,
            List<Map<String, dynamic>>
          >(
            serverX509Names,
            (value) =>
                pulumi.Input.encodeList<
                  X509CertificateNameResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificateId: pulumi.decodeOptionalInput(
        map['clientCertificateId'],
        pulumi.decodeString,
      ),
      clientCertificatethumbprint: pulumi.decodeOptionalInput(
        map['clientCertificatethumbprint'],
        pulumi.decodeString,
      ),
      managementEndpoints: pulumi.decodeInput(
        map['managementEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxPartitionResolutionRetries: pulumi.decodeOptionalInput(
        map['maxPartitionResolutionRetries'],
        pulumi.decodeInt,
      ),
      serverCertificateThumbprints: pulumi.decodeOptionalInput(
        map['serverCertificateThumbprints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverX509Names: pulumi.decodeOptionalInput(
        map['serverX509Names'],
        (value) =>
            pulumi.decodeObjectList(value, X509CertificateNameResponse.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_service_fabric_cluster_server_x509_name.dart';

class const BackendServiceFabricCluster({
  /// The client certificate resource id for the management endpoint.
  ///
  /// &gt; **Note:** At least one of `clientCertificateThumbprint`, and `clientCertificateId` must be set.
  final pulumi.Input<String?>? clientCertificateId,

  /// The client certificate thumbprint for the management endpoint.
  final pulumi.Input<String?>? clientCertificateThumbprint,

  /// A list of cluster management endpoints.
  required final pulumi.Input<List<String>> managementEndpoints,

  /// The maximum number of retries when attempting resolve the partition.
  required final pulumi.Input<int> maxPartitionResolutionRetries,

  /// A list of thumbprints of the server certificates of the Service Fabric cluster.
  final pulumi.Input<List<String>?>? serverCertificateThumbprints,

  /// One or more `serverX509Name` blocks as documented below.
  final pulumi.Input<List<BackendServiceFabricClusterServerX509Name>?>?
  serverX509Names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificateId': ?clientCertificateId,
      'clientCertificateThumbprint': ?clientCertificateThumbprint,
      'managementEndpoints': managementEndpoints,
      'maxPartitionResolutionRetries': maxPartitionResolutionRetries,
      'serverCertificateThumbprints': ?serverCertificateThumbprints,
      'serverX509Names':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendServiceFabricClusterServerX509Name>,
            List<Map<String, dynamic>>
          >(
            serverX509Names,
            (value) =>
                pulumi.Input.encodeList<
                  BackendServiceFabricClusterServerX509Name,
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
      clientCertificateThumbprint: pulumi.decodeOptionalInput(
        map['clientCertificateThumbprint'],
        pulumi.decodeString,
      ),
      managementEndpoints: pulumi.decodeInput(
        map['managementEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxPartitionResolutionRetries: pulumi.decodeInput(
        map['maxPartitionResolutionRetries'],
        pulumi.decodeInt,
      ),
      serverCertificateThumbprints: pulumi.decodeOptionalInput(
        map['serverCertificateThumbprints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serverX509Names: pulumi.decodeOptionalInput(
        map['serverX509Names'],
        (value) => pulumi.decodeObjectList(
          value,
          BackendServiceFabricClusterServerX509Name.fromMap,
        ),
      ),
    );
  }
}

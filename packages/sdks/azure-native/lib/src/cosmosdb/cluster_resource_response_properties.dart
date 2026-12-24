// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_error_response.dart';
import 'certificate_response.dart';
import 'seed_node_response.dart';

/// Properties of a managed Cassandra cluster.
class const ClusterResourceResponseProperties({
  /// Which authentication method Cassandra should use to authenticate clients. 'None' turns off authentication, so should not be used except in emergencies. 'Cassandra' is the default password based authentication. The default is 'Cassandra'.
  final pulumi.Input<String?>? authenticationMethod,

  /// How to connect to the azure services needed for running the cluster
  final pulumi.Input<String?>? azureConnectionMethod,

  /// Whether Cassandra audit logging is enabled
  final pulumi.Input<bool?>? cassandraAuditLoggingEnabled,

  /// Which version of Cassandra should this cluster converge to running (e.g., 3.11). When updated, the cluster may take some time to migrate to the new version.
  final pulumi.Input<String?>? cassandraVersion,

  /// List of TLS certificates used to authorize clients connecting to the cluster. All connections are TLS encrypted whether clientCertificates is set or not, but if clientCertificates is set, the managed Cassandra cluster will reject all connections not bearing a TLS client certificate that can be validated from one or more of the public certificates in this property.
  final pulumi.Input<List<CertificateResponse>?>? clientCertificates,

  /// If you need to set the clusterName property in cassandra.yaml to something besides the resource name of the cluster, set the value to use on this property.
  final pulumi.Input<String?>? clusterNameOverride,

  /// Whether the cluster and associated data centers has been deallocated.
  final pulumi.Input<bool?>? deallocated,

  /// Resource id of a subnet that this cluster's management service should have its network interface attached to. The subnet must be routable to all subnets that will be delegated to data centers. The resource id must be of the form '/subscriptions/&lt;subscription id&gt;/resourceGroups/&lt;resource group&gt;/providers/Microsoft.Network/virtualNetworks/&lt;virtual network&gt;/subnets/&lt;subnet&gt;'
  final pulumi.Input<String?>? delegatedManagementSubnetId,

  /// List of TLS certificates used to authorize gossip from unmanaged data centers. The TLS certificates of all nodes in unmanaged data centers must be verifiable using one of the certificates provided in this property.
  final pulumi.Input<List<CertificateResponse>?>? externalGossipCertificates,

  /// List of IP addresses of seed nodes in unmanaged data centers. These will be added to the seed node lists of all managed nodes.
  final pulumi.Input<List<SeedNodeResponse>?>? externalSeedNodes,

  /// List of TLS certificates that unmanaged nodes must trust for gossip with managed nodes. All managed nodes will present TLS client certificates that are verifiable using one of the certificates provided in this property.
  required final pulumi.Input<List<CertificateResponse>> gossipCertificates,

  /// (Deprecated) Number of hours to wait between taking a backup of the cluster.
  final pulumi.Input<int?>? hoursBetweenBackups,

  /// If the Connection Method is VPN, this is the Id of the private link resource that the datacenters need to connect to.
  required final pulumi.Input<String> privateLinkResourceId,

  /// Hostname or IP address where the Prometheus endpoint containing data about the managed Cassandra nodes can be reached.
  final pulumi.Input<SeedNodeResponse?>? prometheusEndpoint,

  /// Error related to resource provisioning.
  final pulumi.Input<CassandraErrorResponse?>? provisionError,

  /// The status of the resource at the time the operation was called.
  final pulumi.Input<String?>? provisioningState,

  /// Should automatic repairs run on this cluster? If omitted, this is true, and should stay true unless you are running a hybrid cluster where you are already doing your own repairs.
  final pulumi.Input<bool?>? repairEnabled,

  /// List of IP addresses of seed nodes in the managed data centers. These should be added to the seed node lists of all unmanaged nodes.
  required final pulumi.Input<List<SeedNodeResponse>> seedNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMethod': ?authenticationMethod,
      'azureConnectionMethod': ?azureConnectionMethod,
      'cassandraAuditLoggingEnabled': ?cassandraAuditLoggingEnabled,
      'cassandraVersion': ?cassandraVersion,
      'clientCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateResponse>,
            List<Map<String, dynamic>>
          >(
            clientCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterNameOverride': ?clusterNameOverride,
      'deallocated': ?deallocated,
      'delegatedManagementSubnetId': ?delegatedManagementSubnetId,
      'externalGossipCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateResponse>,
            List<Map<String, dynamic>>
          >(
            externalGossipCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'externalSeedNodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SeedNodeResponse>,
            List<Map<String, dynamic>>
          >(
            externalSeedNodes,
            (value) =>
                pulumi.Input.encodeList<SeedNodeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'gossipCertificates':
          pulumi.Input.mapInputValue<
            List<CertificateResponse>,
            List<Map<String, dynamic>>
          >(
            gossipCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hoursBetweenBackups': ?hoursBetweenBackups,
      'privateLinkResourceId': privateLinkResourceId,
      'prometheusEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            SeedNodeResponse,
            Map<String, dynamic>
          >(prometheusEndpoint, (value) => value.toMap()),
      'provisionError':
          ?pulumi.Input.mapOptionalInputValue<
            CassandraErrorResponse,
            Map<String, dynamic>
          >(provisionError, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'repairEnabled': ?repairEnabled,
      'seedNodes':
          pulumi.Input.mapInputValue<
            List<SeedNodeResponse>,
            List<Map<String, dynamic>>
          >(
            seedNodes,
            (value) =>
                pulumi.Input.encodeList<SeedNodeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMethod: pulumi.decodeOptionalInput(
        map['authenticationMethod'],
        pulumi.decodeString,
      ),
      azureConnectionMethod: pulumi.decodeOptionalInput(
        map['azureConnectionMethod'],
        pulumi.decodeString,
      ),
      cassandraAuditLoggingEnabled: pulumi.decodeOptionalInput(
        map['cassandraAuditLoggingEnabled'],
        pulumi.decodeBool,
      ),
      cassandraVersion: pulumi.decodeOptionalInput(
        map['cassandraVersion'],
        pulumi.decodeString,
      ),
      clientCertificates: pulumi.decodeOptionalInput(
        map['clientCertificates'],
        (value) => pulumi.decodeObjectList(value, CertificateResponse.fromMap),
      ),
      clusterNameOverride: pulumi.decodeOptionalInput(
        map['clusterNameOverride'],
        pulumi.decodeString,
      ),
      deallocated: pulumi.decodeOptionalInput(
        map['deallocated'],
        pulumi.decodeBool,
      ),
      delegatedManagementSubnetId: pulumi.decodeOptionalInput(
        map['delegatedManagementSubnetId'],
        pulumi.decodeString,
      ),
      externalGossipCertificates: pulumi.decodeOptionalInput(
        map['externalGossipCertificates'],
        (value) => pulumi.decodeObjectList(value, CertificateResponse.fromMap),
      ),
      externalSeedNodes: pulumi.decodeOptionalInput(
        map['externalSeedNodes'],
        (value) => pulumi.decodeObjectList(value, SeedNodeResponse.fromMap),
      ),
      gossipCertificates: pulumi.decodeInput(
        map['gossipCertificates'],
        (value) => pulumi.decodeObjectList(value, CertificateResponse.fromMap),
      ),
      hoursBetweenBackups: pulumi.decodeOptionalInput(
        map['hoursBetweenBackups'],
        pulumi.decodeInt,
      ),
      privateLinkResourceId: pulumi.decodeInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      prometheusEndpoint: pulumi.decodeOptionalObjectInput(
        map['prometheusEndpoint'],
        SeedNodeResponse.fromMap,
      ),
      provisionError: pulumi.decodeOptionalObjectInput(
        map['provisionError'],
        CassandraErrorResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      repairEnabled: pulumi.decodeOptionalInput(
        map['repairEnabled'],
        pulumi.decodeBool,
      ),
      seedNodes: pulumi.decodeInput(
        map['seedNodes'],
        (value) => pulumi.decodeObjectList(value, SeedNodeResponse.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_broker_capacity_config.dart';
import 'cluster_capacity_config.dart';
import 'cluster_gcp_config.dart';
import 'cluster_public_cluster_detail.dart';
import 'cluster_rebalance_config.dart';
import 'cluster_tls_config.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// The bootstrap address of the Kafka cluster. Use port :9092 for SASL connection and :9192 for mTLS connection
  final pulumi.Input<String?>? bootstrapAddress,

  /// Capacity configuration at a per-broker level within the Kafka cluster. The config will be appled to each broker in the cluster.
  /// Structure is documented below.
  final pulumi.Input<ClusterBrokerCapacityConfig?>? brokerCapacityConfig,

  /// A capacity configuration of a Kafka cluster.
  /// Structure is documented below.
  final pulumi.Input<ClusterCapacityConfig?>? capacityConfig,

  /// The ID to use for the cluster, which will become the final component of the cluster's name. The ID must be 1-63 characters long, and match the regular expression `a-z?` to comply with RFC 1035. This value is structured like: `my-cluster-id`.
  final pulumi.Input<String?>? clusterId,

  /// The time when the cluster was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Configuration properties for a Kafka cluster deployed to Google Cloud Platform.
  /// Structure is documented below.
  final pulumi.Input<ClusterGcpConfig?>? gcpConfig,

  /// The Apache Kafka version of the cluster. Specifically, this value is the finalized metadata version.
  /// If not specified during cluster creation, defaults to `3.7.x`.
  /// If you manage Kafka versions outside of Terraform, leave this field unset to avoid a permanent diff.
  final pulumi.Input<String?>? kafkaVersion,

  /// List of label KEY=VALUE pairs to add. Keys must start with a lowercase character and contain only hyphens (-), underscores ( ), lowercase characters, and numbers. Values must contain only hyphens (-), underscores ( ), lowercase characters, and numbers.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// ID of the location of the Kafka resource. See https://cloud.google.com/managed-kafka/docs/locations for a list of supported locations.
  final pulumi.Input<String?>? location,

  /// The name of the cluster. Structured like: `projects/PROJECT_ID/locations/LOCATION/clusters/CLUSTER_ID`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Details of the public cluster feature for the Kafka cluster.
  /// Structure is documented below.
  final pulumi.Input<List<ClusterPublicClusterDetail>?>? publicClusterDetails,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Defines rebalancing behavior of a Kafka cluster.
  /// Structure is documented below.
  final pulumi.Input<ClusterRebalanceConfig?>? rebalanceConfig,

  /// The current state of the cluster. Possible values: `STATE_UNSPECIFIED`, `CREATING`, `ACTIVE`, `DELETING`.
  final pulumi.Input<String?>? state,

  /// TLS configuration for the Kafka cluster. This is used to configure mTLS authentication. To clear our a TLS configuration that has been previously set, please explicitly add an empty `tlsConfig` block.
  /// Structure is documented below.
  final pulumi.Input<ClusterTlsConfig?>? tlsConfig,

  /// The time when the cluster was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootstrapAddress': ?bootstrapAddress,
      'brokerCapacityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterBrokerCapacityConfig,
            Map<String, dynamic>
          >(brokerCapacityConfig, (value) => value.toMap()),
      'capacityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterCapacityConfig,
            Map<String, dynamic>
          >(capacityConfig, (value) => value.toMap()),
      'clusterId': ?clusterId,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'gcpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterGcpConfig,
            Map<String, dynamic>
          >(gcpConfig, (value) => value.toMap()),
      'kafkaVersion': ?kafkaVersion,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'publicClusterDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterPublicClusterDetail>,
            List<Map<String, dynamic>>
          >(
            publicClusterDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterPublicClusterDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pulumiLabels': ?pulumiLabels,
      'rebalanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterRebalanceConfig,
            Map<String, dynamic>
          >(rebalanceConfig, (value) => value.toMap()),
      'state': ?state,
      'tlsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterTlsConfig,
            Map<String, dynamic>
          >(tlsConfig, (value) => value.toMap()),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootstrapAddress: pulumi.decodeOptionalInput(
        map['bootstrapAddress'],
        pulumi.decodeString,
      ),
      brokerCapacityConfig: pulumi.decodeOptionalObjectInput(
        map['brokerCapacityConfig'],
        ClusterBrokerCapacityConfig.fromMap,
      ),
      capacityConfig: pulumi.decodeOptionalObjectInput(
        map['capacityConfig'],
        ClusterCapacityConfig.fromMap,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gcpConfig: pulumi.decodeOptionalObjectInput(
        map['gcpConfig'],
        ClusterGcpConfig.fromMap,
      ),
      kafkaVersion: pulumi.decodeOptionalInput(
        map['kafkaVersion'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publicClusterDetails: pulumi.decodeOptionalInput(
        map['publicClusterDetails'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterPublicClusterDetail.fromMap),
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      rebalanceConfig: pulumi.decodeOptionalObjectInput(
        map['rebalanceConfig'],
        ClusterRebalanceConfig.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tlsConfig: pulumi.decodeOptionalObjectInput(
        map['tlsConfig'],
        ClusterTlsConfig.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}

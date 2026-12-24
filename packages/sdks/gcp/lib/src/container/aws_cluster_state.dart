// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_cluster_authorization.dart';
import 'aws_cluster_binary_authorization.dart';
import 'aws_cluster_control_plane.dart';
import 'aws_cluster_fleet.dart';
import 'aws_cluster_logging_config.dart';
import 'aws_cluster_networking.dart';
import 'aws_cluster_workload_identity_config.dart';

/// Input properties used for looking up and filtering AwsCluster resources.
class const AwsClusterState({
  /// Optional. Annotations on the cluster. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Configuration related to the cluster RBAC settings.
  final pulumi.Input<AwsClusterAuthorization?>? authorization,

  /// The AWS region where the cluster runs. Each Google Cloud region supports a subset of nearby AWS regions. You can call to list all supported AWS regions within a given Google Cloud region.
  final pulumi.Input<String?>? awsRegion,

  /// Configuration options for the Binary Authorization feature.
  final pulumi.Input<AwsClusterBinaryAuthorization?>? binaryAuthorization,

  /// Configuration related to the cluster control plane.
  final pulumi.Input<AwsClusterControlPlane?>? controlPlane,

  /// Output only. The time at which this cluster was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. A human readable description of this cluster. Cannot be longer than 255 UTF-8 encoded bytes.
  final pulumi.Input<String?>? description,

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveAnnotations,

  /// Output only. The endpoint of the cluster's API server.
  final pulumi.Input<String?>? endpoint,

  /// Allows clients to perform consistent read-modify-writes through optimistic concurrency control. May be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Fleet configuration.
  final pulumi.Input<AwsClusterFleet?>? fleet,

  /// The location for the resource
  final pulumi.Input<String?>? location,

  /// Logging configuration.
  final pulumi.Input<AwsClusterLoggingConfig?>? loggingConfig,

  /// The name of this resource.
  final pulumi.Input<String?>? name,

  /// Cluster-wide networking configuration.
  final pulumi.Input<AwsClusterNetworking?>? networking,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// Output only. If set, there are currently changes in flight to the cluster.
  final pulumi.Input<bool?>? reconciling,

  /// Output only. The current state of the cluster. Possible values: STATE_UNSPECIFIED, PROVISIONING, RUNNING, RECONCILING, STOPPING, ERROR, DEGRADED
  final pulumi.Input<String?>? state,

  /// Output only. A globally unique identifier for the cluster.
  final pulumi.Input<String?>? uid,

  /// Output only. The time at which this cluster was last updated.
  final pulumi.Input<String?>? updateTime,

  /// Output only. Workload Identity settings.
  final pulumi.Input<List<AwsClusterWorkloadIdentityConfig>?>?
  workloadIdentityConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'awsRegion': ?awsRegion,
      'binaryAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterBinaryAuthorization,
            Map<String, dynamic>
          >(binaryAuthorization, (value) => value.toMap()),
      'controlPlane':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterControlPlane,
            Map<String, dynamic>
          >(controlPlane, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveAnnotations': ?effectiveAnnotations,
      'endpoint': ?endpoint,
      'etag': ?etag,
      'fleet':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterFleet,
            Map<String, dynamic>
          >(fleet, (value) => value.toMap()),
      'location': ?location,
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
      'name': ?name,
      'networking':
          ?pulumi.Input.mapOptionalInputValue<
            AwsClusterNetworking,
            Map<String, dynamic>
          >(networking, (value) => value.toMap()),
      'project': ?project,
      'reconciling': ?reconciling,
      'state': ?state,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'workloadIdentityConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AwsClusterWorkloadIdentityConfig>,
            List<Map<String, dynamic>>
          >(
            workloadIdentityConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AwsClusterWorkloadIdentityConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        AwsClusterAuthorization.fromMap,
      ),
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      binaryAuthorization: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorization'],
        AwsClusterBinaryAuthorization.fromMap,
      ),
      controlPlane: pulumi.decodeOptionalObjectInput(
        map['controlPlane'],
        AwsClusterControlPlane.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveAnnotations: pulumi.decodeOptionalInput(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      fleet: pulumi.decodeOptionalObjectInput(
        map['fleet'],
        AwsClusterFleet.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        AwsClusterLoggingConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networking: pulumi.decodeOptionalObjectInput(
        map['networking'],
        AwsClusterNetworking.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      workloadIdentityConfigs: pulumi.decodeOptionalInput(
        map['workloadIdentityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AwsClusterWorkloadIdentityConfig.fromMap,
        ),
      ),
    );
  }
}

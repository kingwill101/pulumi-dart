// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_directory_services.dart';
import 'instance_effective_replication.dart';
import 'instance_file_shares.dart';
import 'instance_initial_replication.dart';
import 'instance_network.dart';
import 'instance_performance_config.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Indicates whether the instance is protected against deletion.
  final pulumi.Input<bool?>? deletionProtectionEnabled,

  /// The reason for enabling deletion protection.
  final pulumi.Input<String?>? deletionProtectionReason,

  /// A description of the instance.
  final pulumi.Input<String?>? description,

  /// The desiredReplicaState field controls the state of a replica. Terraform will attempt to make the actual state of the replica match the desired state.
  final pulumi.Input<String?>? desiredReplicaState,

  /// Directory Services configuration.
  /// Should only be set if protocol is "NFS_V4_1".
  /// Structure is documented below.
  final pulumi.Input<InstanceDirectoryServices?>? directoryServices,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Output only fields for replication configuration.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceEffectiveReplication>?>?
  effectiveReplications,

  /// Server-specified ETag for the instance resource to prevent
  /// simultaneous updates from overwriting each other.
  final pulumi.Input<String?>? etag,

  /// File system shares on the instance. For this version, only a
  /// single file share is supported.
  /// Structure is documented below.
  final pulumi.Input<InstanceFileShares?>? fileShares,

  /// Replication configuration, once set, this cannot be updated.
  /// Additionally this should be specified on the replica instance only, indicating the active as the peerInstance
  /// Structure is documented below.
  final pulumi.Input<InstanceInitialReplication?>? initialReplication,

  /// KMS key name used for data encryption.
  final pulumi.Input<String?>? kmsKeyName,

  /// Resource labels to represent user-provided metadata.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The name of the location of the instance. This can be a region for ENTERPRISE tier instances.
  final pulumi.Input<String?>? location,

  /// The resource name of the instance.
  final pulumi.Input<String?>? name,

  /// VPC networks to which the instance is connected. For this version,
  /// only a single network is supported.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceNetwork>?>? networks,

  /// Performance configuration for the instance. If not provided,
  /// the default performance settings will be used.
  /// Structure is documented below.
  final pulumi.Input<InstancePerformanceConfig?>? performanceConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Either NFSv3, for using NFS version 3 as file sharing protocol,
  /// or NFSv4.1, for using NFS version 4.1 as file sharing protocol.
  /// NFSv4.1 can be used with HIGH_SCALE_SSD, ZONAL, REGIONAL and ENTERPRISE.
  /// The default is NFSv3.
  /// Default value is `NFS_V3`.
  /// Possible values are: `NFS_V3`, `NFS_V4_1`.
  final pulumi.Input<String?>? protocol,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// A map of resource manager tags. Resource manager tag keys
  /// and values have the same definition as resource manager
  /// tags. Keys must be in the format tagKeys/{tag_key_id},
  /// and values are in the format tagValues/456. The field is
  /// ignored when empty. The field is immutable and causes
  /// resource replacement when mutated. This field is only set
  /// at create time and modifying this field after creation
  /// will trigger recreation. To apply tags to an existing
  /// resource, see the `gcp.tags.TagValue` resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The service tier of the instance.
  /// Possible values include: STANDARD, PREMIUM, BASIC_HDD, BASIC_SSD, HIGH_SCALE_SSD, ZONAL, REGIONAL and ENTERPRISE
  final pulumi.Input<String?>? tier,

  /// (Optional, Deprecated)
  /// The name of the Filestore zone of the instance.
  ///
  /// &gt; **Warning:** `zone` is deprecated and will be removed in a future major release. Use `location` instead.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'deletionProtectionReason': ?deletionProtectionReason,
      'description': ?description,
      'desiredReplicaState': ?desiredReplicaState,
      'directoryServices':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceDirectoryServices,
            Map<String, dynamic>
          >(directoryServices, (value) => value.toMap()),
      'effectiveLabels': ?effectiveLabels,
      'effectiveReplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceEffectiveReplication>,
            List<Map<String, dynamic>>
          >(
            effectiveReplications,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceEffectiveReplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': ?etag,
      'fileShares':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFileShares,
            Map<String, dynamic>
          >(fileShares, (value) => value.toMap()),
      'initialReplication':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceInitialReplication,
            Map<String, dynamic>
          >(initialReplication, (value) => value.toMap()),
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<InstanceNetwork, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'performanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePerformanceConfig,
            Map<String, dynamic>
          >(performanceConfig, (value) => value.toMap()),
      'project': ?project,
      'protocol': ?protocol,
      'pulumiLabels': ?pulumiLabels,
      'tags': ?tags,
      'tier': ?tier,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtectionEnabled: pulumi.decodeOptionalInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      deletionProtectionReason: pulumi.decodeOptionalInput(
        map['deletionProtectionReason'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      desiredReplicaState: pulumi.decodeOptionalInput(
        map['desiredReplicaState'],
        pulumi.decodeString,
      ),
      directoryServices: pulumi.decodeOptionalObjectInput(
        map['directoryServices'],
        InstanceDirectoryServices.fromMap,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveReplications: pulumi.decodeOptionalInput(
        map['effectiveReplications'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceEffectiveReplication.fromMap,
        ),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      fileShares: pulumi.decodeOptionalObjectInput(
        map['fileShares'],
        InstanceFileShares.fromMap,
      ),
      initialReplication: pulumi.decodeOptionalObjectInput(
        map['initialReplication'],
        InstanceInitialReplication.fromMap,
      ),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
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
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(value, InstanceNetwork.fromMap),
      ),
      performanceConfig: pulumi.decodeOptionalObjectInput(
        map['performanceConfig'],
        InstancePerformanceConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}

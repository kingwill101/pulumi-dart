// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_maintenance_policy.dart';
import 'instance_maintenance_schedule.dart';
import 'instance_memcache_node.dart';
import 'instance_memcache_parameters.dart';
import 'instance_node_config.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// The full name of the GCE network to connect the instance to.  If not provided,
  /// 'default' will be used.
  final pulumi.Input<String?>? authorizedNetwork,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether Terraform will be prevented from destroying the instance.
  /// When a `terraform destroy` or `pulumi up` would delete the instance,
  /// the command will fail if this field is not set to false in Terraform state.
  /// When the field is set to true or unset in Terraform state, a `pulumi up`
  /// or `terraform destroy` that would delete the instance will fail.
  /// When the field is set to false, deleting the instance is allowed.
  final pulumi.Input<bool?>? deletionProtection,

  /// Endpoint for Discovery API
  final pulumi.Input<String?>? discoveryEndpoint,

  /// A user-visible name for the instance.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Resource labels to represent user-provided metadata.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Maintenance policy for an instance.
  /// Structure is documented below.
  final pulumi.Input<InstanceMaintenancePolicy?>? maintenancePolicy,

  /// Output only. Published maintenance schedule.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceMaintenanceSchedule>?>? maintenanceSchedules,

  /// The full version of memcached server running on this instance.
  final pulumi.Input<String?>? memcacheFullVersion,

  /// Additional information about the instance state, if available.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceMemcacheNode>?>? memcacheNodes,

  /// User-specified parameters for this memcache instance.
  /// Structure is documented below.
  final pulumi.Input<InstanceMemcacheParameters?>? memcacheParameters,

  /// The major version of Memcached software. If not provided, latest supported version will be used.
  /// Currently the latest supported major version is MEMCACHE_1_5. The minor version will be automatically
  /// determined by our system based on the latest supported minor version.
  /// Default value is `MEMCACHE_1_5`.
  /// Possible values are: `MEMCACHE_1_5`, `MEMCACHE_1_6_15`.
  final pulumi.Input<String?>? memcacheVersion,

  /// The resource name of the instance.
  final pulumi.Input<String?>? name,

  /// Configuration for memcache nodes.
  /// Structure is documented below.
  final pulumi.Input<InstanceNodeConfig?>? nodeConfig,

  /// Number of nodes in the memcache instance.
  final pulumi.Input<int?>? nodeCount,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The region of the Memcache instance. If it is not provided, the provider region is used.
  final pulumi.Input<String?>? region,

  /// Contains the name of allocated IP address ranges associated with
  /// the private service access connection for example, "test-default"
  /// associated with IP range 10.0.0.0/29.
  final pulumi.Input<List<String>?>? reservedIpRangeIds,

  /// Zones where memcache nodes should be provisioned.  If not
  /// provided, all zones will be used.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedNetwork': ?authorizedNetwork,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'discoveryEndpoint': ?discoveryEndpoint,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'labels': ?labels,
      'maintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenancePolicy,
            Map<String, dynamic>
          >(maintenancePolicy, (value) => value.toMap()),
      'maintenanceSchedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceMaintenanceSchedule>,
            List<Map<String, dynamic>>
          >(
            maintenanceSchedules,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceMaintenanceSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memcacheFullVersion': ?memcacheFullVersion,
      'memcacheNodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceMemcacheNode>,
            List<Map<String, dynamic>>
          >(
            memcacheNodes,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceMemcacheNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memcacheParameters':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMemcacheParameters,
            Map<String, dynamic>
          >(memcacheParameters, (value) => value.toMap()),
      'memcacheVersion': ?memcacheVersion,
      'name': ?name,
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceNodeConfig,
            Map<String, dynamic>
          >(nodeConfig, (value) => value.toMap()),
      'nodeCount': ?nodeCount,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'reservedIpRangeIds': ?reservedIpRangeIds,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedNetwork: pulumi.decodeOptionalInput(
        map['authorizedNetwork'],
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
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      discoveryEndpoint: pulumi.decodeOptionalInput(
        map['discoveryEndpoint'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['maintenancePolicy'],
        InstanceMaintenancePolicy.fromMap,
      ),
      maintenanceSchedules: pulumi.decodeOptionalInput(
        map['maintenanceSchedules'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceMaintenanceSchedule.fromMap),
      ),
      memcacheFullVersion: pulumi.decodeOptionalInput(
        map['memcacheFullVersion'],
        pulumi.decodeString,
      ),
      memcacheNodes: pulumi.decodeOptionalInput(
        map['memcacheNodes'],
        (value) => pulumi.decodeObjectList(value, InstanceMemcacheNode.fromMap),
      ),
      memcacheParameters: pulumi.decodeOptionalObjectInput(
        map['memcacheParameters'],
        InstanceMemcacheParameters.fromMap,
      ),
      memcacheVersion: pulumi.decodeOptionalInput(
        map['memcacheVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        InstanceNodeConfig.fromMap,
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservedIpRangeIds: pulumi.decodeOptionalInput(
        map['reservedIpRangeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

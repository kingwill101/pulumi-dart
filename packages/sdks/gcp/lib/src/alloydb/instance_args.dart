// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_client_connection_config.dart';
import 'instance_connection_pool_config.dart';
import 'instance_machine_config.dart';
import 'instance_network_config.dart';
import 'instance_observability_config.dart';
import 'instance_psc_instance_config.dart';
import 'instance_query_insights_config.dart';
import 'instance_read_pool_config.dart';

/// {@template pulumi_alloydb_instance_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_alloydb_instance_instance_args_doc}
class const InstanceArgs({
  /// 'Specifies whether an instance needs to spin up. Once the instance is
  /// active, the activation policy can be updated to the `NEVER` to stop the
  /// instance. Likewise, the activation policy can be updated to `ALWAYS` to
  /// start the instance.
  /// There are restrictions around when an instance can/cannot be activated (for
  /// example, a read pool instance should be stopped before stopping primary
  /// etc.). Please refer to the API documentation for more details.
  /// Possible values are: `ACTIVATION_POLICY_UNSPECIFIED`, `ALWAYS`, `NEVER`.'
  /// Possible values are: `ACTIVATION_POLICY_UNSPECIFIED`, `ALWAYS`, `NEVER`.
  final pulumi.Input<String?>? activationPolicy,

  /// Annotations to allow client tools to store small amount of arbitrary data. This is distinct from labels.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// 'Availability type of a primary Instance. Defaults to REGIONAL.
  /// Primary instances can be either ZONAL or REGIONAL. Read Pool instances
  /// derive their availability from `read_pool_config.node_count`: a pool
  /// with one node is ZONAL, while a pool with two or more nodes is REGIONAL.
  /// Read Pool instances do not support setting this field directly.
  /// Possible values are: `AVAILABILITY_TYPE_UNSPECIFIED`, `ZONAL`, `REGIONAL`.'
  /// Possible values are: `AVAILABILITY_TYPE_UNSPECIFIED`, `ZONAL`, `REGIONAL`.
  final pulumi.Input<String?>? availabilityType,

  /// Client connection specific configurations.
  /// Structure is documented below.
  final pulumi.Input<InstanceClientConnectionConfig?>? clientConnectionConfig,

  /// Identifies the alloydb cluster. Must be in the format
  /// 'projects/{project}/locations/{location}/clusters/{cluster_id}'
  required final pulumi.Input<String> cluster,

  /// Configuration for Managed Connection Pool.
  /// Structure is documented below.
  final pulumi.Input<InstanceConnectionPoolConfig?>? connectionPoolConfig,

  /// Database flags. Set at instance level. * They are copied from primary instance on read instance creation. * Read instances can set new or override existing flags that are relevant for reads, e.g. for enabling columnar cache on a read instance. Flags set on read instance may or may not be present on primary.
  final pulumi.Input<Map<String, String>?>? databaseFlags,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-settable and human-readable display name for the Instance.
  final pulumi.Input<String?>? displayName,

  /// The Compute Engine zone that the instance should serve from, per https://cloud.google.com/compute/docs/regions-zones This can ONLY be specified for ZONAL instances. If present for a REGIONAL instance, an error will be thrown. If this is absent for a ZONAL instance, instance is created in a random zone with available capacity.
  final pulumi.Input<String?>? gceZone,

  /// The ID of the alloydb instance.
  required final pulumi.Input<String> instanceId,

  /// The type of the instance.
  /// If the instance type is READ_POOL, provide the associated PRIMARY/SECONDARY instance in the `dependsOn` meta-data attribute.
  /// If the instance type is SECONDARY, point to the clusterType of the associated secondary cluster instead of mentioning SECONDARY.
  /// Example: {instance_type = google_alloydb_cluster.&lt;secondary_cluster_name&gt;.cluster_type} instead of {instance_type = SECONDARY}
  /// If the instance type is SECONDARY, the terraform delete instance operation does not delete the secondary instance but abandons it instead.
  /// Use deletionPolicy = "FORCE" in the associated secondary cluster and delete the cluster forcefully to delete the secondary cluster as well its associated secondary instance.
  /// Users can undo the delete secondary instance action by importing the deleted secondary instance by calling terraform import.
  /// Possible values are: `PRIMARY`, `READ_POOL`, `SECONDARY`.
  required final pulumi.Input<String> instanceType,

  /// User-defined labels for the alloydb instance.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Configurations for the machines that host the underlying database engine.
  /// Structure is documented below.
  final pulumi.Input<InstanceMachineConfig?>? machineConfig,

  /// Instance level network configuration.
  /// Structure is documented below.
  final pulumi.Input<InstanceNetworkConfig?>? networkConfig,

  /// (Optional, Beta)
  /// Configuration for enhanced query insights.
  /// Structure is documented below.
  final pulumi.Input<InstanceObservabilityConfig?>? observabilityConfig,

  /// Configuration for Private Service Connect (PSC) for the instance.
  /// Structure is documented below.
  final pulumi.Input<InstancePscInstanceConfig?>? pscInstanceConfig,

  /// Configuration for query insights.
  /// Structure is documented below.
  final pulumi.Input<InstanceQueryInsightsConfig?>? queryInsightsConfig,

  /// Read pool specific config. If the instance type is READ_POOL, this configuration must be provided.
  /// Structure is documented below.
  final pulumi.Input<InstanceReadPoolConfig?>? readPoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationPolicy': ?activationPolicy,
      'annotations': ?annotations,
      'availabilityType': ?availabilityType,
      'clientConnectionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceClientConnectionConfig,
            Map<String, dynamic>
          >(clientConnectionConfig, (value) => value.toMap()),
      'cluster': cluster,
      'connectionPoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceConnectionPoolConfig,
            Map<String, dynamic>
          >(connectionPoolConfig, (value) => value.toMap()),
      'databaseFlags': ?databaseFlags,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'gceZone': ?gceZone,
      'instanceId': instanceId,
      'instanceType': instanceType,
      'labels': ?labels,
      'machineConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMachineConfig,
            Map<String, dynamic>
          >(machineConfig, (value) => value.toMap()),
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'observabilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceObservabilityConfig,
            Map<String, dynamic>
          >(observabilityConfig, (value) => value.toMap()),
      'pscInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePscInstanceConfig,
            Map<String, dynamic>
          >(pscInstanceConfig, (value) => value.toMap()),
      'queryInsightsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceQueryInsightsConfig,
            Map<String, dynamic>
          >(queryInsightsConfig, (value) => value.toMap()),
      'readPoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceReadPoolConfig,
            Map<String, dynamic>
          >(readPoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationPolicy: pulumi.decodeOptionalInput(
        map['activationPolicy'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      availabilityType: pulumi.decodeOptionalInput(
        map['availabilityType'],
        pulumi.decodeString,
      ),
      clientConnectionConfig: pulumi.decodeOptionalObjectInput(
        map['clientConnectionConfig'],
        InstanceClientConnectionConfig.fromMap,
      ),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      connectionPoolConfig: pulumi.decodeOptionalObjectInput(
        map['connectionPoolConfig'],
        InstanceConnectionPoolConfig.fromMap,
      ),
      databaseFlags: pulumi.decodeOptionalInput(
        map['databaseFlags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      gceZone: pulumi.decodeOptionalInput(map['gceZone'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineConfig: pulumi.decodeOptionalObjectInput(
        map['machineConfig'],
        InstanceMachineConfig.fromMap,
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        InstanceNetworkConfig.fromMap,
      ),
      observabilityConfig: pulumi.decodeOptionalObjectInput(
        map['observabilityConfig'],
        InstanceObservabilityConfig.fromMap,
      ),
      pscInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['pscInstanceConfig'],
        InstancePscInstanceConfig.fromMap,
      ),
      queryInsightsConfig: pulumi.decodeOptionalObjectInput(
        map['queryInsightsConfig'],
        InstanceQueryInsightsConfig.fromMap,
      ),
      readPoolConfig: pulumi.decodeOptionalObjectInput(
        map['readPoolConfig'],
        InstanceReadPoolConfig.fromMap,
      ),
    );
  }
}

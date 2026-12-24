import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_instance_args.dart';
import 'cluster_instance_state.dart';
import 'engine_type.dart';

/// Provides an RDS Cluster Instance Resource. A Cluster Instance Resource defines
/// attributes that are specific to a single instance in a RDS Cluster,
/// specifically running Amazon Aurora.
///
/// Unlike other RDS resources that support replication, with Amazon Aurora you do
/// not designate a primary and subsequent replicas. Instead, you simply add RDS
/// Instances and Aurora manages the replication. You can use the count
/// meta-parameter to make multiple instances and join them all to the same RDS
/// Cluster, or you may specify different Cluster Instance resources with various
/// `instanceClass` sizes.
///
/// For more information on Amazon Aurora, see [Aurora on Amazon RDS](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_Aurora.html) in the Amazon RDS User Guide.
///
/// &gt; **NOTE:** Deletion Protection from the RDS service can only be enabled at the cluster level, not for individual cluster instances. You can still add the [`protect` CustomResourceOption](https://www.pulumi.com/docs/intro/concepts/programming-model/#protect) to this resource configuration if you desire protection from accidental deletion.
///
/// &gt; **NOTE:** `aurora` is no longer a valid `engine` because of [Amazon Aurora's MySQL-Compatible Edition version 1 end of life](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/Aurora.MySQL56.EOL.html).
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const _default = new aws.rds.Cluster("default", {
///     clusterIdentifier: "aurora-cluster-demo",
///     availabilityZones: [
///         "us-west-2a",
///         "us-west-2b",
///         "us-west-2c",
///     ],
///     databaseName: "mydb",
///     masterUsername: "foo",
///     masterPassword: "barbut8chars",
/// });
/// const clusterInstances: aws.rds.ClusterInstance[] = [];
/// for (let range = 0; range < 2; range++) {
///     clusterInstances.push(new aws.rds.ClusterInstance(`cluster_instances-${range}`, {
///         identifier: `aurora-cluster-demo-${range}`,
///         clusterIdentifier: _default.id,
///         instanceClass: aws.rds.InstanceType.R4_Large,
///         engine: _default.engine.apply((x) => aws.rds.EngineType[x]),
///         engineVersion: _default.engineVersion,
///     }));
/// }
/// ```
/// ```python
/// import pulumi
/// from typing import Any
/// import pulumi_aws as aws
///
/// default = aws.rds.Cluster("default",
///     cluster_identifier="aurora-cluster-demo",
///     availability_zones=[
///         "us-west-2a",
///         "us-west-2b",
///         "us-west-2c",
///     ],
///     database_name="mydb",
///     master_username="foo",
///     master_password="barbut8chars")
/// cluster_instances: list[aws.rds.ClusterInstance] = []
/// for cluster_instances_range in [{"value": i} for i in range(0, 2)]:
///     cluster_instances.append(aws.rds.ClusterInstance(f"cluster_instances-{cluster_instances_range['value']}",
///         identifier=f"aurora-cluster-demo-{cluster_instances_range['value']}",
///         cluster_identifier=default.id,
///         instance_class=aws.rds.InstanceType.R4_LARGE,
///         engine=default.engine.apply(lambda x: aws.rds.EngineType(x)),
///         engine_version=default.engine_version))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var @default = new Aws.Rds.Cluster("default", new()
///     {
///         ClusterIdentifier = "aurora-cluster-demo",
///         AvailabilityZones = new[]
///         {
///             "us-west-2a",
///             "us-west-2b",
///             "us-west-2c",
///         },
///         DatabaseName = "mydb",
///         MasterUsername = "foo",
///         MasterPassword = "barbut8chars",
///     });
///
///     var clusterInstances = new List<Aws.Rds.ClusterInstance>();
///     for (var rangeIndex = 0; rangeIndex < 2; rangeIndex++)
///     {
///         var range = new { Value = rangeIndex };
///         clusterInstances.Add(new Aws.Rds.ClusterInstance($"cluster_instances-{range.Value}", new()
///         {
///             Identifier = $"aurora-cluster-demo-{range.Value}",
///             ClusterIdentifier = @default.Id,
///             InstanceClass = Aws.Rds.InstanceType.R4_Large,
///             Engine = @default.Engine.Apply(System.Enum.Parse<Aws.Rds.EngineType>),
///             EngineVersion = @default.EngineVersion,
///         }));
///     }
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"fmt"
///
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/rds"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_default, err := rds.NewCluster(ctx, "default", &rds.ClusterArgs{
/// 			ClusterIdentifier: pulumi.String("aurora-cluster-demo"),
/// 			AvailabilityZones: pulumi.StringArray{
/// 				pulumi.String("us-west-2a"),
/// 				pulumi.String("us-west-2b"),
/// 				pulumi.String("us-west-2c"),
/// 			},
/// 			DatabaseName:   pulumi.String("mydb"),
/// 			MasterUsername: pulumi.String("foo"),
/// 			MasterPassword: pulumi.String("barbut8chars"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		var clusterInstances []*rds.ClusterInstance
/// 		for index := 0; index < 2; index++ {
/// 			key0 := index
/// 			val0 := index
/// 			__res, err := rds.NewClusterInstance(ctx, fmt.Sprintf("cluster_instances-%v", key0), &rds.ClusterInstanceArgs{
/// 				Identifier:        pulumi.Sprintf("aurora-cluster-demo-%v", val0),
/// 				ClusterIdentifier: _default.ID(),
/// 				InstanceClass:     pulumi.String(rds.InstanceType_R4_Large),
/// 				Engine:            _default.Engine.ApplyT(func(x *string) rds.EngineType { return rds.EngineType(*x) }).(rds.EngineTypeOutput),
/// 				EngineVersion:     _default.EngineVersion,
/// 			})
/// 			if err != nil {
/// 				return err
/// 			}
/// 			clusterInstances = append(clusterInstances, __res)
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_rds_cluster_instance" "cluster_instances" {
///   count = 2
///   pulumi {
///     name ="cluster_instances-${count.index}"
///   }
///   lifecycle {
///     create_before_destroy = true
///   }
///   identifier         ="aurora-cluster-demo-${count.index}"
///   cluster_identifier = aws_rds_cluster.default.id
///   instance_class     = "db.r4.large"
///   engine             = aws_rds_cluster.default.engine
///   engine_version     = aws_rds_cluster.default.engine_version
/// }
/// resource "aws_rds_cluster" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cluster_identifier = "aurora-cluster-demo"
///   availability_zones = ["us-west-2a", "us-west-2b", "us-west-2c"]
///   database_name      = "mydb"
///   master_username    = "foo"
///   master_password    = "barbut8chars"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.rds.Cluster;
/// import com.pulumi.aws.rds.ClusterArgs;
/// import com.pulumi.aws.rds.ClusterInstance;
/// import com.pulumi.aws.rds.ClusterInstanceArgs;
/// import com.pulumi.codegen.internal.KeyedValue;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var default_ = new Cluster("default", ClusterArgs.builder()
///             .clusterIdentifier("aurora-cluster-demo")
///             .availabilityZones(
///                 "us-west-2a",
///                 "us-west-2b",
///                 "us-west-2c")
///             .databaseName("mydb")
///             .masterUsername("foo")
///             .masterPassword("barbut8chars")
///             .build());
///
///         for (var i = 0; i < 2; i++) {
///             new ClusterInstance("clusterInstances-" + i, ClusterInstanceArgs.builder()
///                 .identifier(String.format("aurora-cluster-demo-%s", range.value()))
///                 .clusterIdentifier(default_.id())
///                 .instanceClass(com.pulumi.aws.rds.enums.InstanceType.R4_Large)
///                 .engine(default_.engine())
///                 .engineVersion(default_.engineVersion())
///                 .build());
///
///
/// }
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   clusterInstances:
///     type: aws:rds:ClusterInstance
///     name: cluster_instances
///     properties:
///       identifier: aurora-cluster-demo-${range.value}
///       clusterIdentifier: ${default.id}
///       instanceClass: db.r4.large
///       engine: ${default.engine}
///       engineVersion: ${default.engineVersion}
///     options: {}
///   default:
///     type: aws:rds:Cluster
///     properties:
///       clusterIdentifier: aurora-cluster-demo
///       availabilityZones:
///         - us-west-2a
///         - us-west-2b
///         - us-west-2c
///       databaseName: mydb
///       masterUsername: foo
///       masterPassword: barbut8chars
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `identifier` (String) Identifier of the RDS Cluster Instance.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import RDS Cluster Instances using the `identifier`. For example:
///
/// ```sh
/// $ pulumi import aws:rds/clusterInstance:ClusterInstance prod_instance_1 aurora-cluster-instance-1
/// ```
class ClusterInstance extends pulumi.CustomResource {
  /// Whether any database modifications are applied immediately, or during the next maintenance window. Default is `false`.
  late final pulumi.Output<bool> applyImmediately;

  /// ARN of cluster instance
  late final pulumi.Output<String> arn;

  /// Whether minor engine upgrades will be applied automatically to the DB instance during the maintenance window. Default `true`.
  late final pulumi.Output<bool?> autoMinorVersionUpgrade;

  /// EC2 Availability Zone that the DB instance is created in. See [docs](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html) about the details.
  late final pulumi.Output<String> availabilityZone;

  /// Identifier of the CA certificate for the DB instance.
  late final pulumi.Output<String> caCertIdentifier;

  /// Identifier of the `aws.rds.Cluster` in which to launch this instance.
  late final pulumi.Output<String> clusterIdentifier;

  /// Whether to copy all of the user-defined tags from the DB instance to snapshots of the DB instance. Default `false`.
  late final pulumi.Output<bool?> copyTagsToSnapshot;

  /// Instance profile associated with the underlying Amazon EC2 instance of an RDS Custom DB instance.
  late final pulumi.Output<String?> customIamInstanceProfile;

  /// Name of the DB parameter group to associate with this instance.
  late final pulumi.Output<String> dbParameterGroupName;

  /// DB subnet group to associate with this DB instance. The default behavior varies depending on whether `dbSubnetGroupName` is specified. Please refer to official [AWS documentation](https://docs.aws.amazon.com/cli/latest/reference/rds/create-db-instance.html) to understand how `dbSubnetGroupName` and `publiclyAccessible` parameters affect DB instance behaviour. **NOTE:** This must match the `dbSubnetGroupName` of the attached `aws.rds.Cluster`.
  late final pulumi.Output<String> dbSubnetGroupName;

  /// Region-unique, immutable identifier for the DB instance.
  late final pulumi.Output<String> dbiResourceId;

  /// DNS address for this instance. May not be writable
  late final pulumi.Output<String> endpoint;

  /// Name of the database engine to be used for the RDS cluster instance. Valid Values: `aurora-mysql`, `aurora-postgresql`, `mysql`, `postgres`. (Note that `mysql` and `postgres` are Multi-AZ RDS clusters).
  late final pulumi.Output<EngineType> engine;

  /// Database engine version. Please note that to upgrade the `engineVersion` of the instance, it must be done on the `aws.rds.Cluster` `engineVersion`. Trying to upgrade in `aws.rds.ClusterInstance` will not update the `engineVersion`.
  late final pulumi.Output<String> engineVersion;

  /// Database engine version
  late final pulumi.Output<String> engineVersionActual;

  /// Forces an instance to be destroyed when a part of a read replica cluster. **Note:** will promote the read replica to a standalone cluster before instance deletion.
  late final pulumi.Output<bool?> forceDestroy;

  /// Identifier for the RDS instance, if omitted, Pulumi will assign a random, unique identifier.
  late final pulumi.Output<String> identifier;

  /// Creates a unique identifier beginning with the specified prefix. Conflicts with `identifier`.
  late final pulumi.Output<String> identifierPrefix;

  /// Instance class to use. For details on CPU and memory, see [Scaling Aurora DB Instances](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Aurora.Managing.html). Aurora uses `db.*` instance classes/types. Please see [AWS Documentation](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.DBInstanceClass.html) for currently available instance classes and complete details. For Aurora Serverless v2 use `db.serverless`.
  late final pulumi.Output<String> instanceClass;

  /// ARN for the KMS encryption key if one is set to the cluster.
  late final pulumi.Output<String> kmsKeyId;

  /// Interval, in seconds, between points when Enhanced Monitoring metrics are collected for the DB instance. To disable collecting Enhanced Monitoring metrics, specify 0. The default is 0. Valid Values: 0, 1, 5, 10, 15, 30, 60.
  late final pulumi.Output<int?> monitoringInterval;

  /// ARN for the IAM role that permits RDS to send enhanced monitoring metrics to CloudWatch Logs. You can find more information on the [AWS Documentation](http://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_Monitoring.html) what IAM permissions are needed to allow Enhanced Monitoring for RDS Instances.
  late final pulumi.Output<String> monitoringRoleArn;

  /// Network type of the DB instance.
  late final pulumi.Output<String> networkType;

  /// Whether Performance Insights is enabled. **NOTE:** When Performance Insights is configured at the cluster level through `aws.rds.Cluster`, this argument cannot be set to a value that conflicts with the cluster's configuration.
  late final pulumi.Output<bool> performanceInsightsEnabled;

  /// ARN for the KMS key to encrypt Performance Insights data. When specifying `performanceInsightsKmsKeyId`, `performanceInsightsEnabled` needs to be set to true.
  late final pulumi.Output<String> performanceInsightsKmsKeyId;

  /// Amount of time in days to retain Performance Insights data. Valid values are `7`, `731` (2 years) or a multiple of `31`. When specifying `performanceInsightsRetentionPeriod`, `performanceInsightsEnabled` needs to be set to true. Defaults to '7'.
  late final pulumi.Output<int> performanceInsightsRetentionPeriod;

  /// Database port
  late final pulumi.Output<int> port;

  /// Daily time range during which automated backups are created if automated backups are enabled. Eg: "04:00-09:00". **NOTE:** If `preferredBackupWindow` is set at the cluster level, this argument **must** be omitted.
  late final pulumi.Output<String> preferredBackupWindow;

  /// Window to perform maintenance in. Syntax: "ddd:hh24:mi-ddd:hh24:mi". Eg: "Mon:00:00-Mon:03:00".
  late final pulumi.Output<String> preferredMaintenanceWindow;

  /// Default 0. Failover Priority setting on instance level. The reader who has lower tier has higher priority to get promoted to writer.
  late final pulumi.Output<int?> promotionTier;

  /// Bool to control if instance is publicly accessible. Default `false`. See the documentation on [Creating DB Instances](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_CreateDBInstance.html) for more details on controlling this property.
  late final pulumi.Output<bool> publiclyAccessible;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Whether the DB cluster is encrypted.
  late final pulumi.Output<bool> storageEncrypted;

  /// Map of tags to assign to the instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Set of RDS event categories (for example `failure`, `maintenance`) to check for after create and update operations. If set, the provider describes RDS events reported for this instance during the operation and surfaces a warning diagnostic, with the RDS event message, for each one found in these categories. Has no effect if unset; see [DescribeEvents](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_DescribeEvents.html) and the `aws.rds.getEvents` data source for the source of these events. Requires the `rds:DescribeEvents` IAM permission when set.
  late final pulumi.Output<List<String>?> warningEventCategories;

  /// Boolean indicating if this instance is writable. `False` indicates this instance is a read replica.
  late final pulumi.Output<bool> writer;

  /// Creates a new [ClusterInstance].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ClusterInstance]. {@macro pulumi_rds_cluster_instance_cluster_instance_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ClusterInstance(
    String name, {
    ClusterInstanceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:rds/clusterInstance:ClusterInstance',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    applyImmediately = registerOutput<bool>('applyImmediately');
    arn = registerOutput<String>('arn');
    autoMinorVersionUpgrade = registerOutput<bool?>('autoMinorVersionUpgrade');
    availabilityZone = registerOutput<String>('availabilityZone');
    caCertIdentifier = registerOutput<String>('caCertIdentifier');
    clusterIdentifier = registerOutput<String>('clusterIdentifier');
    copyTagsToSnapshot = registerOutput<bool?>('copyTagsToSnapshot');
    customIamInstanceProfile = registerOutput<String?>(
      'customIamInstanceProfile',
    );
    dbParameterGroupName = registerOutput<String>('dbParameterGroupName');
    dbSubnetGroupName = registerOutput<String>('dbSubnetGroupName');
    dbiResourceId = registerOutput<String>('dbiResourceId');
    endpoint = registerOutput<String>('endpoint');
    engine = registerOutput<EngineType>(
      'engine',
      decoder: (raw) => pulumi.decodeEnumOptional(raw, EngineType.fromValue),
    );
    engineVersion = registerOutput<String>('engineVersion');
    engineVersionActual = registerOutput<String>('engineVersionActual');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    identifier = registerOutput<String>('identifier');
    identifierPrefix = registerOutput<String>('identifierPrefix');
    instanceClass = registerOutput<String>('instanceClass');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    monitoringInterval = registerOutput<int?>('monitoringInterval');
    monitoringRoleArn = registerOutput<String>('monitoringRoleArn');
    networkType = registerOutput<String>('networkType');
    performanceInsightsEnabled = registerOutput<bool>(
      'performanceInsightsEnabled',
    );
    performanceInsightsKmsKeyId = registerOutput<String>(
      'performanceInsightsKmsKeyId',
    );
    performanceInsightsRetentionPeriod = registerOutput<int>(
      'performanceInsightsRetentionPeriod',
    );
    port = registerOutput<int>('port');
    preferredBackupWindow = registerOutput<String>('preferredBackupWindow');
    preferredMaintenanceWindow = registerOutput<String>(
      'preferredMaintenanceWindow',
    );
    promotionTier = registerOutput<int?>('promotionTier');
    publiclyAccessible = registerOutput<bool>('publiclyAccessible');
    region = registerOutput<String>('region');
    storageEncrypted = registerOutput<bool>('storageEncrypted');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    warningEventCategories = registerOutput<List<String>?>(
      'warningEventCategories',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    writer = registerOutput<bool>('writer');
  }

  /// Gets an existing [ClusterInstance] resource's state with the given [name] and [id].
  static ClusterInstance get(
    String name,
    pulumi.Input<String> id, {
    ClusterInstanceState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ClusterInstance._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ClusterInstance._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:rds/clusterInstance:ClusterInstance',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    applyImmediately = registerOutput<bool>('applyImmediately');
    arn = registerOutput<String>('arn');
    autoMinorVersionUpgrade = registerOutput<bool?>('autoMinorVersionUpgrade');
    availabilityZone = registerOutput<String>('availabilityZone');
    caCertIdentifier = registerOutput<String>('caCertIdentifier');
    clusterIdentifier = registerOutput<String>('clusterIdentifier');
    copyTagsToSnapshot = registerOutput<bool?>('copyTagsToSnapshot');
    customIamInstanceProfile = registerOutput<String?>(
      'customIamInstanceProfile',
    );
    dbParameterGroupName = registerOutput<String>('dbParameterGroupName');
    dbSubnetGroupName = registerOutput<String>('dbSubnetGroupName');
    dbiResourceId = registerOutput<String>('dbiResourceId');
    endpoint = registerOutput<String>('endpoint');
    engine = registerOutput<EngineType>(
      'engine',
      decoder: (raw) => pulumi.decodeEnumOptional(raw, EngineType.fromValue),
    );
    engineVersion = registerOutput<String>('engineVersion');
    engineVersionActual = registerOutput<String>('engineVersionActual');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    identifier = registerOutput<String>('identifier');
    identifierPrefix = registerOutput<String>('identifierPrefix');
    instanceClass = registerOutput<String>('instanceClass');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    monitoringInterval = registerOutput<int?>('monitoringInterval');
    monitoringRoleArn = registerOutput<String>('monitoringRoleArn');
    networkType = registerOutput<String>('networkType');
    performanceInsightsEnabled = registerOutput<bool>(
      'performanceInsightsEnabled',
    );
    performanceInsightsKmsKeyId = registerOutput<String>(
      'performanceInsightsKmsKeyId',
    );
    performanceInsightsRetentionPeriod = registerOutput<int>(
      'performanceInsightsRetentionPeriod',
    );
    port = registerOutput<int>('port');
    preferredBackupWindow = registerOutput<String>('preferredBackupWindow');
    preferredMaintenanceWindow = registerOutput<String>(
      'preferredMaintenanceWindow',
    );
    promotionTier = registerOutput<int?>('promotionTier');
    publiclyAccessible = registerOutput<bool>('publiclyAccessible');
    region = registerOutput<String>('region');
    storageEncrypted = registerOutput<bool>('storageEncrypted');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    warningEventCategories = registerOutput<List<String>?>(
      'warningEventCategories',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    writer = registerOutput<bool>('writer');
  }

  /// Creates a typed reference to an existing [ClusterInstance] resource.
  ClusterInstance.reference(String urn)
    : super(
        'aws:rds/clusterInstance:ClusterInstance',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    applyImmediately = registerOutput<bool>('applyImmediately');
    arn = registerOutput<String>('arn');
    autoMinorVersionUpgrade = registerOutput<bool?>('autoMinorVersionUpgrade');
    availabilityZone = registerOutput<String>('availabilityZone');
    caCertIdentifier = registerOutput<String>('caCertIdentifier');
    clusterIdentifier = registerOutput<String>('clusterIdentifier');
    copyTagsToSnapshot = registerOutput<bool?>('copyTagsToSnapshot');
    customIamInstanceProfile = registerOutput<String?>(
      'customIamInstanceProfile',
    );
    dbParameterGroupName = registerOutput<String>('dbParameterGroupName');
    dbSubnetGroupName = registerOutput<String>('dbSubnetGroupName');
    dbiResourceId = registerOutput<String>('dbiResourceId');
    endpoint = registerOutput<String>('endpoint');
    engine = registerOutput<EngineType>(
      'engine',
      decoder: (raw) => pulumi.decodeEnumOptional(raw, EngineType.fromValue),
    );
    engineVersion = registerOutput<String>('engineVersion');
    engineVersionActual = registerOutput<String>('engineVersionActual');
    forceDestroy = registerOutput<bool?>('forceDestroy');
    identifier = registerOutput<String>('identifier');
    identifierPrefix = registerOutput<String>('identifierPrefix');
    instanceClass = registerOutput<String>('instanceClass');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    monitoringInterval = registerOutput<int?>('monitoringInterval');
    monitoringRoleArn = registerOutput<String>('monitoringRoleArn');
    networkType = registerOutput<String>('networkType');
    performanceInsightsEnabled = registerOutput<bool>(
      'performanceInsightsEnabled',
    );
    performanceInsightsKmsKeyId = registerOutput<String>(
      'performanceInsightsKmsKeyId',
    );
    performanceInsightsRetentionPeriod = registerOutput<int>(
      'performanceInsightsRetentionPeriod',
    );
    port = registerOutput<int>('port');
    preferredBackupWindow = registerOutput<String>('preferredBackupWindow');
    preferredMaintenanceWindow = registerOutput<String>(
      'preferredMaintenanceWindow',
    );
    promotionTier = registerOutput<int?>('promotionTier');
    publiclyAccessible = registerOutput<bool>('publiclyAccessible');
    region = registerOutput<String>('region');
    storageEncrypted = registerOutput<bool>('storageEncrypted');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    warningEventCategories = registerOutput<List<String>?>(
      'warningEventCategories',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    writer = registerOutput<bool>('writer');
  }
}

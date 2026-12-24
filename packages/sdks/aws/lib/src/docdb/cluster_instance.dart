import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_instance_args.dart';
import 'cluster_instance_state.dart';

/// Provides an DocumentDB Cluster Resource Instance. A Cluster Instance Resource defines attributes that are specific to a single instance in a DocumentDB Cluster.
///
/// You do not designate a primary and subsequent replicas. Instead, you simply add DocumentDB Instances and DocumentDB manages the replication. You can use the count meta-parameter to make multiple instances and join them all to the same DocumentDB Cluster, or you may specify different Cluster Instance resources with various `instanceClass` sizes.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const _default = new aws.docdb.Cluster("default", {
///     clusterIdentifier: "docdb-cluster-demo",
///     availabilityZones: [
///         "us-west-2a",
///         "us-west-2b",
///         "us-west-2c",
///     ],
///     masterUsername: "foo",
///     masterPassword: "barbut8chars",
/// });
/// const clusterInstances: aws.docdb.ClusterInstance[] = [];
/// for (let range = 0; range < 2; range++) {
///     clusterInstances.push(new aws.docdb.ClusterInstance(`cluster_instances-${range}`, {
///         identifier: `docdb-cluster-demo-${range}`,
///         clusterIdentifier: _default.id,
///         instanceClass: "db.r5.large",
///     }));
/// }
/// ```
/// ```python
/// import pulumi
/// from typing import Any
/// import pulumi_aws as aws
///
/// default = aws.docdb.Cluster("default",
///     cluster_identifier="docdb-cluster-demo",
///     availability_zones=[
///         "us-west-2a",
///         "us-west-2b",
///         "us-west-2c",
///     ],
///     master_username="foo",
///     master_password="barbut8chars")
/// cluster_instances: list[aws.docdb.ClusterInstance] = []
/// for cluster_instances_range in [{"value": i} for i in range(0, 2)]:
///     cluster_instances.append(aws.docdb.ClusterInstance(f"cluster_instances-{cluster_instances_range['value']}",
///         identifier=f"docdb-cluster-demo-{cluster_instances_range['value']}",
///         cluster_identifier=default.id,
///         instance_class="db.r5.large"))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var @default = new Aws.DocDB.Cluster("default", new()
///     {
///         ClusterIdentifier = "docdb-cluster-demo",
///         AvailabilityZones = new[]
///         {
///             "us-west-2a",
///             "us-west-2b",
///             "us-west-2c",
///         },
///         MasterUsername = "foo",
///         MasterPassword = "barbut8chars",
///     });
///
///     var clusterInstances = new List<Aws.DocDB.ClusterInstance>();
///     for (var rangeIndex = 0; rangeIndex < 2; rangeIndex++)
///     {
///         var range = new { Value = rangeIndex };
///         clusterInstances.Add(new Aws.DocDB.ClusterInstance($"cluster_instances-{range.Value}", new()
///         {
///             Identifier = $"docdb-cluster-demo-{range.Value}",
///             ClusterIdentifier = @default.Id,
///             InstanceClass = "db.r5.large",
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
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/docdb"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_default, err := docdb.NewCluster(ctx, "default", &docdb.ClusterArgs{
/// 			ClusterIdentifier: pulumi.String("docdb-cluster-demo"),
/// 			AvailabilityZones: pulumi.StringArray{
/// 				pulumi.String("us-west-2a"),
/// 				pulumi.String("us-west-2b"),
/// 				pulumi.String("us-west-2c"),
/// 			},
/// 			MasterUsername: pulumi.String("foo"),
/// 			MasterPassword: pulumi.String("barbut8chars"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		var clusterInstances []*docdb.ClusterInstance
/// 		for index := 0; index < 2; index++ {
/// 			key0 := index
/// 			val0 := index
/// 			__res, err := docdb.NewClusterInstance(ctx, fmt.Sprintf("cluster_instances-%v", key0), &docdb.ClusterInstanceArgs{
/// 				Identifier:        pulumi.Sprintf("docdb-cluster-demo-%v", val0),
/// 				ClusterIdentifier: _default.ID(),
/// 				InstanceClass:     pulumi.String("db.r5.large"),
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
/// resource "aws_docdb_cluster_instance" "cluster_instances" {
///   count = 2
///   pulumi {
///     name ="cluster_instances-${count.index}"
///   }
///   lifecycle {
///     create_before_destroy = true
///   }
///   identifier         ="docdb-cluster-demo-${count.index}"
///   cluster_identifier = aws_docdb_cluster.default.id
///   instance_class     = "db.r5.large"
/// }
/// resource "aws_docdb_cluster" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cluster_identifier = "docdb-cluster-demo"
///   availability_zones = ["us-west-2a", "us-west-2b", "us-west-2c"]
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
/// import com.pulumi.aws.docdb.Cluster;
/// import com.pulumi.aws.docdb.ClusterArgs;
/// import com.pulumi.aws.docdb.ClusterInstance;
/// import com.pulumi.aws.docdb.ClusterInstanceArgs;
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
///             .clusterIdentifier("docdb-cluster-demo")
///             .availabilityZones(
///                 "us-west-2a",
///                 "us-west-2b",
///                 "us-west-2c")
///             .masterUsername("foo")
///             .masterPassword("barbut8chars")
///             .build());
///
///         for (var i = 0; i < 2; i++) {
///             new ClusterInstance("clusterInstances-" + i, ClusterInstanceArgs.builder()
///                 .identifier(String.format("docdb-cluster-demo-%s", range.value()))
///                 .clusterIdentifier(default_.id())
///                 .instanceClass("db.r5.large")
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
///     type: aws:docdb:ClusterInstance
///     name: cluster_instances
///     properties:
///       identifier: docdb-cluster-demo-${range.value}
///       clusterIdentifier: ${default.id}
///       instanceClass: db.r5.large
///     options: {}
///   default:
///     type: aws:docdb:Cluster
///     properties:
///       clusterIdentifier: docdb-cluster-demo
///       availabilityZones:
///         - us-west-2a
///         - us-west-2b
///         - us-west-2c
///       masterUsername: foo
///       masterPassword: barbut8chars
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import DocumentDB Cluster Instances using the `identifier`. For example:
///
/// ```sh
/// $ pulumi import aws:docdb/clusterInstance:ClusterInstance prod_instance_1 aurora-cluster-instance-1
/// ```
class ClusterInstance extends pulumi.CustomResource {
  /// Whether any database modifications are applied immediately, or during the next maintenance window. Default is`false`.
  late final pulumi.Output<bool?> applyImmediately;

  /// ARN of cluster instance
  late final pulumi.Output<String> arn;

  /// Parameter does not apply to Amazon DocumentDB. Amazon DocumentDB does not perform minor version upgrades regardless of the value set (see [docs](https://docs.aws.amazon.com/documentdb/latest/developerguide/API_DBInstance.html)). Default `true`.
  late final pulumi.Output<bool?> autoMinorVersionUpgrade;

  /// EC2 Availability Zone that the DB instance is created in. See [docs](https://docs.aws.amazon.com/documentdb/latest/developerguide/API_CreateDBInstance.html) about the details.
  late final pulumi.Output<String> availabilityZone;

  /// Identifier of the certificate authority (CA) certificate for the DB instance.
  late final pulumi.Output<String> caCertIdentifier;

  /// Whether to restart the DB instance when rotating its SSL/TLS certificate. By default, AWS restarts the DB instance when you rotate your SSL/TLS certificate. The certificate is not updated until the DB instance is restarted. Set to `false` only if you are not using SSL/TLS to connect to the DB instance.
  late final pulumi.Output<String?> certificateRotationRestart;

  /// Identifier of the `aws.docdb.Cluster` in which to launch this instance.
  late final pulumi.Output<String> clusterIdentifier;

  /// Copy all DB instance `tags` to snapshots. Default is `false`.
  late final pulumi.Output<bool?> copyTagsToSnapshot;

  /// DB subnet group to associate with this DB instance.
  late final pulumi.Output<String> dbSubnetGroupName;

  /// Region-unique, immutable identifier for the DB instance.
  late final pulumi.Output<String> dbiResourceId;

  /// Value that indicates whether to enable Performance Insights for the DB Instance. Default `false`. See [docs] (https://docs.aws.amazon.com/documentdb/latest/developerguide/performance-insights.html) about the details.
  late final pulumi.Output<bool?> enablePerformanceInsights;

  /// DNS address for this instance. May not be writable
  late final pulumi.Output<String> endpoint;

  /// Name of the database engine to be used for the DocumentDB instance. Defaults to `docdb`. Valid Values: `docdb`.
  late final pulumi.Output<String?> engine;

  /// Database engine version
  late final pulumi.Output<String> engineVersion;

  /// The identifier for the DocumentDB instance, if omitted, the provider will assign a random, unique identifier.
  late final pulumi.Output<String> identifier;

  /// Creates a unique identifier beginning with the specified prefix. Conflicts with `identifier`.
  late final pulumi.Output<String> identifierPrefix;

  /// Instance class to use. For details on CPU and memory, see [Scaling for DocumentDB Instances](https://docs.aws.amazon.com/documentdb/latest/developerguide/db-cluster-manage-performance.html#db-cluster-manage-scaling-instance). See the `aws.docdb.getOrderableDbInstance` data source. See [AWS Documentation](https://docs.aws.amazon.com/documentdb/latest/developerguide/db-instance-classes.html#db-instance-class-specs) for complete details.
  late final pulumi.Output<String> instanceClass;

  /// ARN for the KMS encryption key if one is set to the cluster.
  late final pulumi.Output<String> kmsKeyId;

  /// KMS key identifier is the key ARN, key ID, alias ARN, or alias name for the KMS key. If you do not specify a value for PerformanceInsightsKMSKeyId, then Amazon DocumentDB uses your default KMS key.
  late final pulumi.Output<String> performanceInsightsKmsKeyId;

  /// Database port
  late final pulumi.Output<int> port;

  /// Daily time range during which automated backups are created if automated backups are enabled.
  late final pulumi.Output<String> preferredBackupWindow;

  /// Window to perform maintenance in. Syntax: "ddd:hh24:mi-ddd:hh24:mi". Eg: "Mon:00:00-Mon:03:00".
  late final pulumi.Output<String> preferredMaintenanceWindow;

  /// Failover Priority setting on instance level. Default `0`. The reader who has lower tier has higher priority to get promoter to writer.
  late final pulumi.Output<int?> promotionTier;
  late final pulumi.Output<bool> publiclyAccessible;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Whether the DB cluster is encrypted.
  late final pulumi.Output<bool> storageEncrypted;

  /// Map of tags to assign to the instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Whether this instance is writable. `False` indicates this instance is a read replica.
  late final pulumi.Output<bool> writer;

  /// Creates a new [ClusterInstance].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ClusterInstance]. {@macro pulumi_docdb_cluster_instance_cluster_instance_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ClusterInstance(
    String name, {
    ClusterInstanceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:docdb/clusterInstance:ClusterInstance',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    applyImmediately = registerOutput<bool?>('applyImmediately');
    arn = registerOutput<String>('arn');
    autoMinorVersionUpgrade = registerOutput<bool?>('autoMinorVersionUpgrade');
    availabilityZone = registerOutput<String>('availabilityZone');
    caCertIdentifier = registerOutput<String>('caCertIdentifier');
    certificateRotationRestart = registerOutput<String?>(
      'certificateRotationRestart',
    );
    clusterIdentifier = registerOutput<String>('clusterIdentifier');
    copyTagsToSnapshot = registerOutput<bool?>('copyTagsToSnapshot');
    dbSubnetGroupName = registerOutput<String>('dbSubnetGroupName');
    dbiResourceId = registerOutput<String>('dbiResourceId');
    enablePerformanceInsights = registerOutput<bool?>(
      'enablePerformanceInsights',
    );
    endpoint = registerOutput<String>('endpoint');
    engine = registerOutput<String?>('engine');
    engineVersion = registerOutput<String>('engineVersion');
    identifier = registerOutput<String>('identifier');
    identifierPrefix = registerOutput<String>('identifierPrefix');
    instanceClass = registerOutput<String>('instanceClass');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    performanceInsightsKmsKeyId = registerOutput<String>(
      'performanceInsightsKmsKeyId',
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
         'aws:docdb/clusterInstance:ClusterInstance',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    applyImmediately = registerOutput<bool?>('applyImmediately');
    arn = registerOutput<String>('arn');
    autoMinorVersionUpgrade = registerOutput<bool?>('autoMinorVersionUpgrade');
    availabilityZone = registerOutput<String>('availabilityZone');
    caCertIdentifier = registerOutput<String>('caCertIdentifier');
    certificateRotationRestart = registerOutput<String?>(
      'certificateRotationRestart',
    );
    clusterIdentifier = registerOutput<String>('clusterIdentifier');
    copyTagsToSnapshot = registerOutput<bool?>('copyTagsToSnapshot');
    dbSubnetGroupName = registerOutput<String>('dbSubnetGroupName');
    dbiResourceId = registerOutput<String>('dbiResourceId');
    enablePerformanceInsights = registerOutput<bool?>(
      'enablePerformanceInsights',
    );
    endpoint = registerOutput<String>('endpoint');
    engine = registerOutput<String?>('engine');
    engineVersion = registerOutput<String>('engineVersion');
    identifier = registerOutput<String>('identifier');
    identifierPrefix = registerOutput<String>('identifierPrefix');
    instanceClass = registerOutput<String>('instanceClass');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    performanceInsightsKmsKeyId = registerOutput<String>(
      'performanceInsightsKmsKeyId',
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
    writer = registerOutput<bool>('writer');
  }

  /// Creates a typed reference to an existing [ClusterInstance] resource.
  ClusterInstance.reference(String urn)
    : super(
        'aws:docdb/clusterInstance:ClusterInstance',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    applyImmediately = registerOutput<bool?>('applyImmediately');
    arn = registerOutput<String>('arn');
    autoMinorVersionUpgrade = registerOutput<bool?>('autoMinorVersionUpgrade');
    availabilityZone = registerOutput<String>('availabilityZone');
    caCertIdentifier = registerOutput<String>('caCertIdentifier');
    certificateRotationRestart = registerOutput<String?>(
      'certificateRotationRestart',
    );
    clusterIdentifier = registerOutput<String>('clusterIdentifier');
    copyTagsToSnapshot = registerOutput<bool?>('copyTagsToSnapshot');
    dbSubnetGroupName = registerOutput<String>('dbSubnetGroupName');
    dbiResourceId = registerOutput<String>('dbiResourceId');
    enablePerformanceInsights = registerOutput<bool?>(
      'enablePerformanceInsights',
    );
    endpoint = registerOutput<String>('endpoint');
    engine = registerOutput<String?>('engine');
    engineVersion = registerOutput<String>('engineVersion');
    identifier = registerOutput<String>('identifier');
    identifierPrefix = registerOutput<String>('identifierPrefix');
    instanceClass = registerOutput<String>('instanceClass');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    performanceInsightsKmsKeyId = registerOutput<String>(
      'performanceInsightsKmsKeyId',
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
    writer = registerOutput<bool>('writer');
  }
}

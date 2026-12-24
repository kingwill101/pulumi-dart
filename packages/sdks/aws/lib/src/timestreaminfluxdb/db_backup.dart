import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_backup_args.dart';
import 'db_backup_state.dart';
import 'db_backup_timeouts.dart';

/// Resource for managing an Amazon Timestream for InfluxDB on-demand backup of a DB instance or DB cluster.
///
/// To configure recurring, automated backups instead, use the `dbBackupConfiguration` block on the `aws.timestreaminfluxdb.DbInstance` or `aws.timestreaminfluxdb.DbCluster` resource.
///
/// ## Example Usage
///
/// ### Basic Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.timestreaminfluxdb.DbBackup("example", {
///     dbResourceId: exampleAwsTimestreaminfluxdbDbInstance.id,
///     name: "example-backup",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.timestreaminfluxdb.DbBackup("example",
///     db_resource_id=example_aws_timestreaminfluxdb_db_instance["id"],
///     name="example-backup")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.TimestreamInfluxDB.DbBackup("example", new()
///     {
///         DbResourceId = exampleAwsTimestreaminfluxdbDbInstance.Id,
///         Name = "example-backup",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/timestreaminfluxdb"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := timestreaminfluxdb.NewDbBackup(ctx, "example", &timestreaminfluxdb.DbBackupArgs{
/// 			DbResourceId: pulumi.Any(exampleAwsTimestreaminfluxdbDbInstance.Id),
/// 			Name:         pulumi.String("example-backup"),
/// 		})
/// 		if err != nil {
/// 			return err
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
/// resource "aws_timestreaminfluxdb_db_backup" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   db_resource_id = exampleAwsTimestreaminfluxdbDbInstance.id
///   name           = "example-backup"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.timestreaminfluxdb.DbBackup;
/// import com.pulumi.aws.timestreaminfluxdb.DbBackupArgs;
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
///         var example = new DbBackup("example", DbBackupArgs.builder()
///             .dbResourceId(exampleAwsTimestreaminfluxdbDbInstance.get("id"))
///             .name("example-backup")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:timestreaminfluxdb:DbBackup
///     properties:
///       dbResourceId: ${exampleAwsTimestreaminfluxdbDbInstance.id}
///       name: example-backup
/// ```
///
///
/// ### Usage with Retention Period
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.timestreaminfluxdb.DbBackup("example", {
///     dbResourceId: exampleAwsTimestreaminfluxdbDbInstance.id,
///     name: "example-backup",
///     retentionDays: 30,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.timestreaminfluxdb.DbBackup("example",
///     db_resource_id=example_aws_timestreaminfluxdb_db_instance["id"],
///     name="example-backup",
///     retention_days=30)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.TimestreamInfluxDB.DbBackup("example", new()
///     {
///         DbResourceId = exampleAwsTimestreaminfluxdbDbInstance.Id,
///         Name = "example-backup",
///         RetentionDays = 30,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/timestreaminfluxdb"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := timestreaminfluxdb.NewDbBackup(ctx, "example", &timestreaminfluxdb.DbBackupArgs{
/// 			DbResourceId:  pulumi.Any(exampleAwsTimestreaminfluxdbDbInstance.Id),
/// 			Name:          pulumi.String("example-backup"),
/// 			RetentionDays: pulumi.Int(30),
/// 		})
/// 		if err != nil {
/// 			return err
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
/// resource "aws_timestreaminfluxdb_db_backup" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   db_resource_id = exampleAwsTimestreaminfluxdbDbInstance.id
///   name           = "example-backup"
///   retention_days = 30
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.timestreaminfluxdb.DbBackup;
/// import com.pulumi.aws.timestreaminfluxdb.DbBackupArgs;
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
///         var example = new DbBackup("example", DbBackupArgs.builder()
///             .dbResourceId(exampleAwsTimestreaminfluxdbDbInstance.get("id"))
///             .name("example-backup")
///             .retentionDays(30)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:timestreaminfluxdb:DbBackup
///     properties:
///       dbResourceId: ${exampleAwsTimestreaminfluxdbDbInstance.id}
///       name: example-backup
///       retentionDays: 30
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `id` (String) ID of the Timestream for InfluxDB backup.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import Timestream for InfluxDB backups using `id`. For example:
///
/// ```sh
/// $ pulumi import aws:timestreaminfluxdb/dbBackup:DbBackup example 01234567890abcdef
/// ```
class DbBackup extends pulumi.CustomResource {
  /// Allocated storage of the resource at the time of backup, in GiB.
  late final pulumi.Output<int> allocatedStorage;

  /// ARN of the backup.
  late final pulumi.Output<String> arn;

  /// Time when the backup was created, in RFC3339 format.
  late final pulumi.Output<String> createdAt;

  /// DB instance type of the resource at the time of backup.
  late final pulumi.Output<String> dbInstanceType;

  /// Identifier of the DB parameter group associated with the backup.
  late final pulumi.Output<String> dbParameterGroupId;

  /// ID of the DB instance or DB cluster to back up.
  late final pulumi.Output<String> dbResourceId;

  /// Storage type of the resource at the time of backup.
  late final pulumi.Output<String> dbStorageType;

  /// Deployment type of the resource that the backup was created from.
  late final pulumi.Output<String> deploymentType;

  /// Engine type of the resource that the backup was created from.
  late final pulumi.Output<String> engineType;

  /// Date after which the backup will be automatically deleted.
  late final pulumi.Output<String> expiresAfter;

  /// Failover mode of the resource at the time of backup.
  late final pulumi.Output<String> failoverMode;

  /// ARN of the Secrets Manager secret containing the InfluxDB auth parameters.
  late final pulumi.Output<String> influxAuthParametersSecretArn;

  /// AWS KMS key ARN used for encryption of the resource at the time of backup. When the source resource uses a customer managed key, the backup uses the same key.
  late final pulumi.Output<String> kmsKeyId;

  /// Name of the backup. Must be unique within the account and Region.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> name;

  /// Network type of the resource at the time of backup.
  late final pulumi.Output<String> networkType;

  /// Port number of the resource at the time of backup.
  late final pulumi.Output<int> port;

  /// Whether the resource was publicly accessible at the time of backup.
  late final pulumi.Output<bool> publiclyAccessible;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Number of days to retain the backup. Valid values are `1` to `3650`.
  late final pulumi.Output<int?> retentionDays;

  /// Current status of the backup.
  late final pulumi.Output<String> status;

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  late final pulumi.Output<DbBackupTimeouts?> timeouts;

  /// Type of backup. For an on-demand backup this is `ON_DEMAND`.
  late final pulumi.Output<String> type;

  /// VPC security group IDs associated with the resource at the time of backup.
  late final pulumi.Output<List<String>> vpcSecurityGroupIds;

  /// VPC subnet IDs associated with the resource at the time of backup.
  late final pulumi.Output<List<String>> vpcSubnetIds;

  /// Creates a new [DbBackup].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DbBackup]. {@macro pulumi_timestreaminfluxdb_db_backup_db_backup_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DbBackup(
    String name, {
    DbBackupArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:timestreaminfluxdb/dbBackup:DbBackup',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    allocatedStorage = registerOutput<int>('allocatedStorage');
    arn = registerOutput<String>('arn');
    createdAt = registerOutput<String>('createdAt');
    dbInstanceType = registerOutput<String>('dbInstanceType');
    dbParameterGroupId = registerOutput<String>('dbParameterGroupId');
    dbResourceId = registerOutput<String>('dbResourceId');
    dbStorageType = registerOutput<String>('dbStorageType');
    deploymentType = registerOutput<String>('deploymentType');
    engineType = registerOutput<String>('engineType');
    expiresAfter = registerOutput<String>('expiresAfter');
    failoverMode = registerOutput<String>('failoverMode');
    influxAuthParametersSecretArn = registerOutput<String>(
      'influxAuthParametersSecretArn',
    );
    kmsKeyId = registerOutput<String>('kmsKeyId');
    this.name = registerOutput<String>('name');
    networkType = registerOutput<String>('networkType');
    port = registerOutput<int>('port');
    publiclyAccessible = registerOutput<bool>('publiclyAccessible');
    region = registerOutput<String>('region');
    retentionDays = registerOutput<int?>('retentionDays');
    status = registerOutput<String>('status');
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
    timeouts = registerOutput<DbBackupTimeouts?>(
      'timeouts',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, DbBackupTimeouts.fromMap),
    );
    type = registerOutput<String>('type');
    vpcSecurityGroupIds = registerOutput<List<String>>(
      'vpcSecurityGroupIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    vpcSubnetIds = registerOutput<List<String>>(
      'vpcSubnetIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [DbBackup] resource's state with the given [name] and [id].
  static DbBackup get(
    String name,
    pulumi.Input<String> id, {
    DbBackupState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DbBackup._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DbBackup._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:timestreaminfluxdb/dbBackup:DbBackup',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    allocatedStorage = registerOutput<int>('allocatedStorage');
    arn = registerOutput<String>('arn');
    createdAt = registerOutput<String>('createdAt');
    dbInstanceType = registerOutput<String>('dbInstanceType');
    dbParameterGroupId = registerOutput<String>('dbParameterGroupId');
    dbResourceId = registerOutput<String>('dbResourceId');
    dbStorageType = registerOutput<String>('dbStorageType');
    deploymentType = registerOutput<String>('deploymentType');
    engineType = registerOutput<String>('engineType');
    expiresAfter = registerOutput<String>('expiresAfter');
    failoverMode = registerOutput<String>('failoverMode');
    influxAuthParametersSecretArn = registerOutput<String>(
      'influxAuthParametersSecretArn',
    );
    kmsKeyId = registerOutput<String>('kmsKeyId');
    this.name = registerOutput<String>('name');
    networkType = registerOutput<String>('networkType');
    port = registerOutput<int>('port');
    publiclyAccessible = registerOutput<bool>('publiclyAccessible');
    region = registerOutput<String>('region');
    retentionDays = registerOutput<int?>('retentionDays');
    status = registerOutput<String>('status');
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
    timeouts = registerOutput<DbBackupTimeouts?>(
      'timeouts',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, DbBackupTimeouts.fromMap),
    );
    type = registerOutput<String>('type');
    vpcSecurityGroupIds = registerOutput<List<String>>(
      'vpcSecurityGroupIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    vpcSubnetIds = registerOutput<List<String>>(
      'vpcSubnetIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [DbBackup] resource.
  DbBackup.reference(String urn)
    : super(
        'aws:timestreaminfluxdb/dbBackup:DbBackup',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    allocatedStorage = registerOutput<int>('allocatedStorage');
    arn = registerOutput<String>('arn');
    createdAt = registerOutput<String>('createdAt');
    dbInstanceType = registerOutput<String>('dbInstanceType');
    dbParameterGroupId = registerOutput<String>('dbParameterGroupId');
    dbResourceId = registerOutput<String>('dbResourceId');
    dbStorageType = registerOutput<String>('dbStorageType');
    deploymentType = registerOutput<String>('deploymentType');
    engineType = registerOutput<String>('engineType');
    expiresAfter = registerOutput<String>('expiresAfter');
    failoverMode = registerOutput<String>('failoverMode');
    influxAuthParametersSecretArn = registerOutput<String>(
      'influxAuthParametersSecretArn',
    );
    kmsKeyId = registerOutput<String>('kmsKeyId');
    name = registerOutput<String>('name');
    networkType = registerOutput<String>('networkType');
    port = registerOutput<int>('port');
    publiclyAccessible = registerOutput<bool>('publiclyAccessible');
    region = registerOutput<String>('region');
    retentionDays = registerOutput<int?>('retentionDays');
    status = registerOutput<String>('status');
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
    timeouts = registerOutput<DbBackupTimeouts?>(
      'timeouts',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, DbBackupTimeouts.fromMap),
    );
    type = registerOutput<String>('type');
    vpcSecurityGroupIds = registerOutput<List<String>>(
      'vpcSecurityGroupIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    vpcSubnetIds = registerOutput<List<String>>(
      'vpcSubnetIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

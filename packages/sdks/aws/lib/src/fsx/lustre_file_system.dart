import 'package:pulumi/pulumi.dart' as pulumi;

import 'lustre_file_system_args.dart';
import 'lustre_file_system_data_read_cache_configuration.dart';
import 'lustre_file_system_log_configuration.dart';
import 'lustre_file_system_metadata_configuration.dart';
import 'lustre_file_system_root_squash_configuration.dart';
import 'lustre_file_system_state.dart';

/// Manages a FSx Lustre File System. See the [FSx Lustre Guide](https://docs.aws.amazon.com/fsx/latest/LustreGuide/what-is.html) for more information.
///
/// &gt; **NOTE:** `autoImportPolicy`, `exportPath`, `importPath` and `importedFileChunkSize` are not supported with the `PERSISTENT_2` deployment type. Use `aws.fsx.DataRepositoryAssociation` instead.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.fsx.LustreFileSystem("example", {
///     importPath: `s3://${exampleAwsS3Bucket.bucket}`,
///     storageCapacity: 1200,
///     subnetIds: exampleAwsSubnet.id,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.fsx.LustreFileSystem("example",
///     import_path=f"s3://{example_aws_s3_bucket['bucket']}",
///     storage_capacity=1200,
///     subnet_ids=example_aws_subnet["id"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Fsx.LustreFileSystem("example", new()
///     {
///         ImportPath = $"s3://{exampleAwsS3Bucket.Bucket}",
///         StorageCapacity = 1200,
///         SubnetIds = exampleAwsSubnet.Id,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/fsx"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := fsx.NewLustreFileSystem(ctx, "example", &fsx.LustreFileSystemArgs{
/// 			ImportPath:      pulumi.Sprintf("s3://%v", exampleAwsS3Bucket.Bucket),
/// 			StorageCapacity: pulumi.Int(1200),
/// 			SubnetIds:       pulumi.Any(exampleAwsSubnet.Id),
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
/// resource "aws_fsx_lustre_file_system" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   import_path      ="s3://${exampleAwsS3Bucket.bucket}"
///   storage_capacity = 1200
///   subnet_ids       = exampleAwsSubnet.id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.fsx.LustreFileSystem;
/// import com.pulumi.aws.fsx.LustreFileSystemArgs;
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
///         var example = new LustreFileSystem("example", LustreFileSystemArgs.builder()
///             .importPath(String.format("s3://%s", exampleAwsS3Bucket.get("bucket")))
///             .storageCapacity(1200)
///             .subnetIds(exampleAwsSubnet.get("id"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:fsx:LustreFileSystem
///     properties:
///       importPath: s3://${exampleAwsS3Bucket.bucket}
///       storageCapacity: 1200
///       subnetIds: ${exampleAwsSubnet.id}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import FSx File Systems using the `id`. For example:
///
/// ```sh
/// $ pulumi import aws:fsx/lustreFileSystem:LustreFileSystem example fs-543ab12b1ca672f33
/// ```
///
/// Certain resource arguments, like `securityGroupIds`, do not have a FSx API method for reading the information after creation. If the argument is set in the Pulumi program on an imported resource, Pulumi will always show a difference. To workaround this behavior, either omit the argument from the Pulumi program or use `ignoreChanges` to hide the difference. For example:
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.fsx.LustreFileSystem("example", {securityGroupIds: [exampleAwsSecurityGroup.id]}, {
///     ignoreChanges: ["securityGroupIds"],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.fsx.LustreFileSystem("example", security_group_ids=[example_aws_security_group["id"]],
/// opts = pulumi.ResourceOptions(ignore_changes=["securityGroupIds"]))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Fsx.LustreFileSystem("example", new()
///     {
///         SecurityGroupIds = new[]
///         {
///             exampleAwsSecurityGroup.Id,
///         },
///     }, new CustomResourceOptions
///     {
///         IgnoreChanges =
///         {
///             "securityGroupIds",
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/fsx"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := fsx.NewLustreFileSystem(ctx, "example", &fsx.LustreFileSystemArgs{
/// 			SecurityGroupIds: pulumi.StringArray{
/// 				exampleAwsSecurityGroup.Id,
/// 			},
/// 		}, pulumi.IgnoreChanges([]string{
/// 			"securityGroupIds",
/// 		}))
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
/// resource "aws_fsx_lustre_file_system" "example" {
///   lifecycle {
///     ignore_changes        = [security_group_ids]
///     create_before_destroy = true
///   }
///   security_group_ids = [exampleAwsSecurityGroup.id]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.fsx.LustreFileSystem;
/// import com.pulumi.aws.fsx.LustreFileSystemArgs;
/// import com.pulumi.resources.CustomResourceOptions;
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
///         var example = new LustreFileSystem("example", LustreFileSystemArgs.builder()
///             .securityGroupIds(exampleAwsSecurityGroup.get("id"))
///             .build(), CustomResourceOptions.builder()
///                 .ignoreChanges("securityGroupIds")
///                 .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:fsx:LustreFileSystem
///     properties:
///       securityGroupIds:
///         - ${exampleAwsSecurityGroup.id}
///     options:
///       ignoreChanges:
///         - securityGroupIds
/// ```
class LustreFileSystem extends pulumi.CustomResource {
  /// ARN of the file system.
  late final pulumi.Output<String> arn;

  /// How Amazon FSx keeps your file and directory listings up to date as you add or modify objects in your linked S3 bucket. see [Auto Import Data Repo](https://docs.aws.amazon.com/fsx/latest/LustreGuide/autoimport-data-repo.html) for more details. Only supported on `PERSISTENT_1` deployment types.
  late final pulumi.Output<String> autoImportPolicy;

  /// Number of days to retain automatic backups. Setting this to 0 disables automatic backups. You can retain automatic backups for a maximum of 90 days. only valid for `PERSISTENT_1` and `PERSISTENT_2` deployment_type.
  late final pulumi.Output<int> automaticBackupRetentionDays;

  /// ID of the source backup to create the filesystem from.
  late final pulumi.Output<String?> backupId;

  /// Whether to copy tags for the file system to backups. Applicable for `PERSISTENT_1` and `PERSISTENT_2` deployment_type. The default value is false.
  late final pulumi.Output<bool?> copyTagsToBackups;

  /// Recurring daily time, in the format HH:MM. HH is the zero-padded hour of the day (0-23), and MM is the zero-padded minute of the hour. For example, 05:00 specifies 5 AM daily. only valid for `PERSISTENT_1` and `PERSISTENT_2` deployment_type. Requires `automaticBackupRetentionDays` to be set.
  late final pulumi.Output<String> dailyAutomaticBackupStartTime;

  /// Sets the data compression configuration for the file system. Valid values are `LZ4` and `NONE`. Default value is `NONE`. Unsetting this value reverts the compression type back to `NONE`.
  late final pulumi.Output<String?> dataCompressionType;
  late final pulumi.Output<LustreFileSystemDataReadCacheConfiguration?>
  dataReadCacheConfiguration;

  /// Filesystem deployment type. One of: `SCRATCH_1`, `SCRATCH_2`, `PERSISTENT_1`, `PERSISTENT_2`.
  late final pulumi.Output<String?> deploymentType;

  /// DNS name for the file system, e.g., `fs-12345678.fsx.us-west-2.amazonaws.com`
  late final pulumi.Output<String> dnsName;

  /// Type of drive cache used by `PERSISTENT_1` filesystems that are provisioned with `HDD` storage_type. Required for `HDD` storage_type, set to either `READ` or `NONE`.
  late final pulumi.Output<String?> driveCacheType;

  /// Adds support for Elastic Fabric Adapter (EFA) and GPUDirect Storage (GDS) to Lustre. This must be set at creation. If set this cannot be changed and this prevents changes to `perUnitStorageThroughput`. This is only supported when deploymentType is set to `PERSISTENT_2`, `metadataConfiguration` is used, and an EFA-enabled security group is attached.
  late final pulumi.Output<bool> efaEnabled;

  /// S3 URI (with optional prefix) where the root of your Amazon FSx file system is exported. Can only be specified with `importPath` argument and the path must use the same Amazon S3 bucket as specified in `importPath`. Set equal to `importPath` to overwrite files on export. Defaults to `s3://{IMPORT BUCKET}/FSxLustre{CREATION TIMESTAMP}`. Only supported on `PERSISTENT_1` deployment types.
  late final pulumi.Output<String> exportPath;

  /// Sets the Lustre version for the file system. Valid values are `2.10`, `2.12`, and `2.15`. When creating a file system, `2.10` is valid for `SCRATCH_1`, `SCRATCH_2`, and `PERSISTENT_1` deployment types; `2.12` and `2.15` are valid for all deployment types. Changing this value to a higher version triggers an in-place upgrade. Changing to a lower version forces resource replacement (destroy and recreate).
  late final pulumi.Output<String> fileSystemTypeVersion;

  /// Map of tags to apply to the file system's final backup.
  ///
  /// **Note:** If the filesystem uses a Scratch deployment type, final backup during delete will always be skipped and this argument will not be used even when set.
  late final pulumi.Output<Map<String, String>?> finalBackupTags;

  /// S3 URI (with optional prefix) that you're using as the data repository for your FSx for Lustre file system. For example, `s3://example-bucket/optional-prefix/`. Only supported on `PERSISTENT_1` deployment types.
  late final pulumi.Output<String?> importPath;

  /// For files imported from a data repository, this value determines the stripe count and maximum amount of data per file (in MiB) stored on a single physical disk. Can only be specified with `importPath` argument. Defaults to `1024`. Minimum of `1` and maximum of `512000`. Only supported on `PERSISTENT_1` deployment types.
  late final pulumi.Output<int> importedFileChunkSize;

  /// ARN for the KMS Key to encrypt the file system at rest, applicable for `PERSISTENT_1` and `PERSISTENT_2` deployment_type. Defaults to an AWS managed KMS Key.
  late final pulumi.Output<String> kmsKeyId;

  /// Lustre logging configuration used when creating an Amazon FSx for Lustre file system. When logging is enabled, Lustre logs error and warning events for data repositories associated with your file system to Amazon CloudWatch Logs. See `logConfiguration` Block for details.
  late final pulumi.Output<LustreFileSystemLogConfiguration> logConfiguration;

  /// Lustre metadata configuration used when creating an Amazon FSx for Lustre file system. This can be used to specify a user provisioned metadata scale. This is only supported when `deploymentType` is set to `PERSISTENT_2`. See `metadataConfiguration` Block for details.
  late final pulumi.Output<LustreFileSystemMetadataConfiguration>
  metadataConfiguration;

  /// Value to be used when mounting the filesystem.
  late final pulumi.Output<String> mountName;

  /// Set of Elastic Network Interface identifiers from which the file system is accessible. As explained in the [documentation](https://docs.aws.amazon.com/fsx/latest/LustreGuide/mounting-on-premises.html), the first network interface returned is the primary network interface.
  late final pulumi.Output<List<String>> networkInterfaceIds;

  /// AWS account identifier that created the file system.
  late final pulumi.Output<String> ownerId;

  /// Amount of read and write throughput for each 1 tebibyte of storage, in MB/s/TiB, required for the `PERSISTENT_1` and `PERSISTENT_2` deployment_type. Valid values for `PERSISTENT_1` deploymentType and `SSD` storageType are 50, 100, 200. Valid values for `PERSISTENT_1` deploymentType and `HDD` storageType are 12, 40. Valid values for `PERSISTENT_2` deploymentType and ` SSD` storageType are 125, 250, 500, 1000.
  late final pulumi.Output<int?> perUnitStorageThroughput;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Lustre root squash configuration used when creating an Amazon FSx for Lustre file system. When enabled, root squash restricts root-level access from clients that try to access your file system as a root user. See `rootSquashConfiguration` Block for details.
  late final pulumi.Output<LustreFileSystemRootSquashConfiguration?>
  rootSquashConfiguration;

  /// List of IDs for the security groups that apply to the specified network interfaces created for file system access. These security groups will apply to all network interfaces.
  late final pulumi.Output<List<String>?> securityGroupIds;

  /// When enabled, will skip the default final backup taken when the file system is deleted. This configuration must be applied separately before attempting to delete the resource to have the desired behavior. Defaults to `true`.
  ///
  /// **Note:** If the filesystem uses a Scratch deployment type, final backup during delete will always be skipped and this argument will not be used even when set.
  late final pulumi.Output<bool?> skipFinalBackup;

  /// Storage capacity (GiB) of the file system. Minimum of `1200`. See more details at [Allowed values for FSx storage capacity](https://docs.aws.amazon.com/fsx/latest/APIReference/API_CreateFileSystem.html#FSx-CreateFileSystem-request-StorageCapacity). Update is allowed only for `SCRATCH_2`, `PERSISTENT_1` and `PERSISTENT_2` deployment types, See more details at [FSx Storage Capacity Update](https://docs.aws.amazon.com/fsx/latest/APIReference/API_UpdateFileSystem.html#FSx-UpdateFileSystem-request-StorageCapacity). Required when not creating filesystem for a backup.
  late final pulumi.Output<int?> storageCapacity;

  /// Filesystem storage type. One of `SSD`, `HDD` or `INTELLIGENT_TIERING`, defaults to `SSD`. `HDD` is only supported on `PERSISTENT_1` deployment types. `INTELLIGENT_TIERING` requires `dataReadCacheConfiguration` and `metadataConfiguration` to be set and is only supported for `PERSISTENT_2` deployment types.
  late final pulumi.Output<String?> storageType;

  /// List of IDs for the subnets that the file system will be accessible from. File systems currently support only one subnet. The file server is also launched in that subnet's Availability Zone.
  late final pulumi.Output<String> subnetIds;

  /// Map of tags to assign to the file system. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Throughput in MBps required for the `INTELLIGENT_TIERING` storage type. Must be 4000 or multiples of 4000.
  late final pulumi.Output<int?> throughputCapacity;

  /// Identifier of the VPC for the file system.
  late final pulumi.Output<String> vpcId;

  /// Preferred start time (in `d:HH:MM` format) to perform weekly maintenance, in the UTC time zone.
  late final pulumi.Output<String> weeklyMaintenanceStartTime;

  /// Creates a new [LustreFileSystem].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [LustreFileSystem]. {@macro pulumi_fsx_lustre_file_system_lustre_file_system_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  LustreFileSystem(
    String name, {
    LustreFileSystemArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:fsx/lustreFileSystem:LustreFileSystem',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    autoImportPolicy = registerOutput<String>('autoImportPolicy');
    automaticBackupRetentionDays = registerOutput<int>(
      'automaticBackupRetentionDays',
    );
    backupId = registerOutput<String?>('backupId');
    copyTagsToBackups = registerOutput<bool?>('copyTagsToBackups');
    dailyAutomaticBackupStartTime = registerOutput<String>(
      'dailyAutomaticBackupStartTime',
    );
    dataCompressionType = registerOutput<String?>('dataCompressionType');
    dataReadCacheConfiguration =
        registerOutput<LustreFileSystemDataReadCacheConfiguration?>(
          'dataReadCacheConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            LustreFileSystemDataReadCacheConfiguration.fromMap,
          ),
        );
    deploymentType = registerOutput<String?>('deploymentType');
    dnsName = registerOutput<String>('dnsName');
    driveCacheType = registerOutput<String?>('driveCacheType');
    efaEnabled = registerOutput<bool>('efaEnabled');
    exportPath = registerOutput<String>('exportPath');
    fileSystemTypeVersion = registerOutput<String>('fileSystemTypeVersion');
    finalBackupTags = registerOutput<Map<String, String>?>(
      'finalBackupTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    importPath = registerOutput<String?>('importPath');
    importedFileChunkSize = registerOutput<int>('importedFileChunkSize');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    logConfiguration = registerOutput<LustreFileSystemLogConfiguration>(
      'logConfiguration',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        LustreFileSystemLogConfiguration.fromMap,
      ),
    );
    metadataConfiguration =
        registerOutput<LustreFileSystemMetadataConfiguration>(
          'metadataConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            LustreFileSystemMetadataConfiguration.fromMap,
          ),
        );
    mountName = registerOutput<String>('mountName');
    networkInterfaceIds = registerOutput<List<String>>(
      'networkInterfaceIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ownerId = registerOutput<String>('ownerId');
    perUnitStorageThroughput = registerOutput<int?>('perUnitStorageThroughput');
    region = registerOutput<String>('region');
    rootSquashConfiguration =
        registerOutput<LustreFileSystemRootSquashConfiguration?>(
          'rootSquashConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            LustreFileSystemRootSquashConfiguration.fromMap,
          ),
        );
    securityGroupIds = registerOutput<List<String>?>(
      'securityGroupIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    skipFinalBackup = registerOutput<bool?>('skipFinalBackup');
    storageCapacity = registerOutput<int?>('storageCapacity');
    storageType = registerOutput<String?>('storageType');
    subnetIds = registerOutput<String>('subnetIds');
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
    throughputCapacity = registerOutput<int?>('throughputCapacity');
    vpcId = registerOutput<String>('vpcId');
    weeklyMaintenanceStartTime = registerOutput<String>(
      'weeklyMaintenanceStartTime',
    );
  }

  /// Gets an existing [LustreFileSystem] resource's state with the given [name] and [id].
  static LustreFileSystem get(
    String name,
    pulumi.Input<String> id, {
    LustreFileSystemState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return LustreFileSystem._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  LustreFileSystem._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:fsx/lustreFileSystem:LustreFileSystem',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    autoImportPolicy = registerOutput<String>('autoImportPolicy');
    automaticBackupRetentionDays = registerOutput<int>(
      'automaticBackupRetentionDays',
    );
    backupId = registerOutput<String?>('backupId');
    copyTagsToBackups = registerOutput<bool?>('copyTagsToBackups');
    dailyAutomaticBackupStartTime = registerOutput<String>(
      'dailyAutomaticBackupStartTime',
    );
    dataCompressionType = registerOutput<String?>('dataCompressionType');
    dataReadCacheConfiguration =
        registerOutput<LustreFileSystemDataReadCacheConfiguration?>(
          'dataReadCacheConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            LustreFileSystemDataReadCacheConfiguration.fromMap,
          ),
        );
    deploymentType = registerOutput<String?>('deploymentType');
    dnsName = registerOutput<String>('dnsName');
    driveCacheType = registerOutput<String?>('driveCacheType');
    efaEnabled = registerOutput<bool>('efaEnabled');
    exportPath = registerOutput<String>('exportPath');
    fileSystemTypeVersion = registerOutput<String>('fileSystemTypeVersion');
    finalBackupTags = registerOutput<Map<String, String>?>(
      'finalBackupTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    importPath = registerOutput<String?>('importPath');
    importedFileChunkSize = registerOutput<int>('importedFileChunkSize');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    logConfiguration = registerOutput<LustreFileSystemLogConfiguration>(
      'logConfiguration',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        LustreFileSystemLogConfiguration.fromMap,
      ),
    );
    metadataConfiguration =
        registerOutput<LustreFileSystemMetadataConfiguration>(
          'metadataConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            LustreFileSystemMetadataConfiguration.fromMap,
          ),
        );
    mountName = registerOutput<String>('mountName');
    networkInterfaceIds = registerOutput<List<String>>(
      'networkInterfaceIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ownerId = registerOutput<String>('ownerId');
    perUnitStorageThroughput = registerOutput<int?>('perUnitStorageThroughput');
    region = registerOutput<String>('region');
    rootSquashConfiguration =
        registerOutput<LustreFileSystemRootSquashConfiguration?>(
          'rootSquashConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            LustreFileSystemRootSquashConfiguration.fromMap,
          ),
        );
    securityGroupIds = registerOutput<List<String>?>(
      'securityGroupIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    skipFinalBackup = registerOutput<bool?>('skipFinalBackup');
    storageCapacity = registerOutput<int?>('storageCapacity');
    storageType = registerOutput<String?>('storageType');
    subnetIds = registerOutput<String>('subnetIds');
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
    throughputCapacity = registerOutput<int?>('throughputCapacity');
    vpcId = registerOutput<String>('vpcId');
    weeklyMaintenanceStartTime = registerOutput<String>(
      'weeklyMaintenanceStartTime',
    );
  }

  /// Creates a typed reference to an existing [LustreFileSystem] resource.
  LustreFileSystem.reference(String urn)
    : super(
        'aws:fsx/lustreFileSystem:LustreFileSystem',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    autoImportPolicy = registerOutput<String>('autoImportPolicy');
    automaticBackupRetentionDays = registerOutput<int>(
      'automaticBackupRetentionDays',
    );
    backupId = registerOutput<String?>('backupId');
    copyTagsToBackups = registerOutput<bool?>('copyTagsToBackups');
    dailyAutomaticBackupStartTime = registerOutput<String>(
      'dailyAutomaticBackupStartTime',
    );
    dataCompressionType = registerOutput<String?>('dataCompressionType');
    dataReadCacheConfiguration =
        registerOutput<LustreFileSystemDataReadCacheConfiguration?>(
          'dataReadCacheConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            LustreFileSystemDataReadCacheConfiguration.fromMap,
          ),
        );
    deploymentType = registerOutput<String?>('deploymentType');
    dnsName = registerOutput<String>('dnsName');
    driveCacheType = registerOutput<String?>('driveCacheType');
    efaEnabled = registerOutput<bool>('efaEnabled');
    exportPath = registerOutput<String>('exportPath');
    fileSystemTypeVersion = registerOutput<String>('fileSystemTypeVersion');
    finalBackupTags = registerOutput<Map<String, String>?>(
      'finalBackupTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    importPath = registerOutput<String?>('importPath');
    importedFileChunkSize = registerOutput<int>('importedFileChunkSize');
    kmsKeyId = registerOutput<String>('kmsKeyId');
    logConfiguration = registerOutput<LustreFileSystemLogConfiguration>(
      'logConfiguration',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        LustreFileSystemLogConfiguration.fromMap,
      ),
    );
    metadataConfiguration =
        registerOutput<LustreFileSystemMetadataConfiguration>(
          'metadataConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            LustreFileSystemMetadataConfiguration.fromMap,
          ),
        );
    mountName = registerOutput<String>('mountName');
    networkInterfaceIds = registerOutput<List<String>>(
      'networkInterfaceIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    ownerId = registerOutput<String>('ownerId');
    perUnitStorageThroughput = registerOutput<int?>('perUnitStorageThroughput');
    region = registerOutput<String>('region');
    rootSquashConfiguration =
        registerOutput<LustreFileSystemRootSquashConfiguration?>(
          'rootSquashConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            LustreFileSystemRootSquashConfiguration.fromMap,
          ),
        );
    securityGroupIds = registerOutput<List<String>?>(
      'securityGroupIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    skipFinalBackup = registerOutput<bool?>('skipFinalBackup');
    storageCapacity = registerOutput<int?>('storageCapacity');
    storageType = registerOutput<String?>('storageType');
    subnetIds = registerOutput<String>('subnetIds');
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
    throughputCapacity = registerOutput<int?>('throughputCapacity');
    vpcId = registerOutput<String>('vpcId');
    weeklyMaintenanceStartTime = registerOutput<String>(
      'weeklyMaintenanceStartTime',
    );
  }
}

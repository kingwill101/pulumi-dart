import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_file_system_args.dart';
import 'windows_file_system_audit_log_configuration.dart';
import 'windows_file_system_disk_iops_configuration.dart';
import 'windows_file_system_self_managed_active_directory.dart';
import 'windows_file_system_state.dart';

/// Manages a FSx Windows File System. See the [FSx Windows Guide](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/what-is.html) for more information.
///
/// &gt; **NOTE:** Either the `activeDirectoryId` argument or `selfManagedActiveDirectory` configuration block must be specified.
///
/// ## Example Usage
///
/// ### Using AWS Directory Service
///
/// Additional information for using AWS Directory Service with Windows File Systems can be found in the [FSx Windows Guide](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/fsx-aws-managed-ad.html).
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.fsx.WindowsFileSystem("example", {
///     activeDirectoryId: exampleAwsDirectoryServiceDirectory.id,
///     kmsKeyId: exampleAwsKmsKey.arn,
///     storageCapacity: 32,
///     subnetIds: [exampleAwsSubnet.id],
///     throughputCapacity: 32,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.fsx.WindowsFileSystem("example",
///     active_directory_id=example_aws_directory_service_directory["id"],
///     kms_key_id=example_aws_kms_key["arn"],
///     storage_capacity=32,
///     subnet_ids=[example_aws_subnet["id"]],
///     throughput_capacity=32)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Fsx.WindowsFileSystem("example", new()
///     {
///         ActiveDirectoryId = exampleAwsDirectoryServiceDirectory.Id,
///         KmsKeyId = exampleAwsKmsKey.Arn,
///         StorageCapacity = 32,
///         SubnetIds = new[]
///         {
///             exampleAwsSubnet.Id,
///         },
///         ThroughputCapacity = 32,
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
/// 		_, err := fsx.NewWindowsFileSystem(ctx, "example", &fsx.WindowsFileSystemArgs{
/// 			ActiveDirectoryId: pulumi.Any(exampleAwsDirectoryServiceDirectory.Id),
/// 			KmsKeyId:          pulumi.Any(exampleAwsKmsKey.Arn),
/// 			StorageCapacity:   pulumi.Int(32),
/// 			SubnetIds: pulumi.StringArray{
/// 				exampleAwsSubnet.Id,
/// 			},
/// 			ThroughputCapacity: pulumi.Int(32),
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
/// resource "aws_fsx_windows_file_system" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   active_directory_id = exampleAwsDirectoryServiceDirectory.id
///   kms_key_id          = exampleAwsKmsKey.arn
///   storage_capacity    = 32
///   subnet_ids          = [exampleAwsSubnet.id]
///   throughput_capacity = 32
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.fsx.WindowsFileSystem;
/// import com.pulumi.aws.fsx.WindowsFileSystemArgs;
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
///         var example = new WindowsFileSystem("example", WindowsFileSystemArgs.builder()
///             .activeDirectoryId(exampleAwsDirectoryServiceDirectory.get("id"))
///             .kmsKeyId(exampleAwsKmsKey.get("arn"))
///             .storageCapacity(32)
///             .subnetIds(exampleAwsSubnet.get("id"))
///             .throughputCapacity(32)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:fsx:WindowsFileSystem
///     properties:
///       activeDirectoryId: ${exampleAwsDirectoryServiceDirectory.id}
///       kmsKeyId: ${exampleAwsKmsKey.arn}
///       storageCapacity: 32
///       subnetIds:
///         - ${exampleAwsSubnet.id}
///       throughputCapacity: 32
/// ```
///
///
/// ### Using a Self-Managed Microsoft Active Directory
///
/// Additional information for using AWS Directory Service with Windows File Systems can be found in the [FSx Windows Guide](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/self-managed-AD.html).
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.fsx.WindowsFileSystem("example", {
///     selfManagedActiveDirectory: {
///         dnsIps: [
///             "10.0.0.111",
///             "10.0.0.222",
///         ],
///         domainName: "corp.example.com",
///         password: "avoid-plaintext-passwords",
///         username: "Admin",
///     },
///     kmsKeyId: exampleAwsKmsKey.arn,
///     storageCapacity: 32,
///     subnetIds: [exampleAwsSubnet.id],
///     throughputCapacity: 32,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.fsx.WindowsFileSystem("example",
///     self_managed_active_directory={
///         "dns_ips": [
///             "10.0.0.111",
///             "10.0.0.222",
///         ],
///         "domain_name": "corp.example.com",
///         "password": "avoid-plaintext-passwords",
///         "username": "Admin",
///     },
///     kms_key_id=example_aws_kms_key["arn"],
///     storage_capacity=32,
///     subnet_ids=[example_aws_subnet["id"]],
///     throughput_capacity=32)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Fsx.WindowsFileSystem("example", new()
///     {
///         SelfManagedActiveDirectory = new Aws.Fsx.Inputs.WindowsFileSystemSelfManagedActiveDirectoryArgs
///         {
///             DnsIps = new[]
///             {
///                 "10.0.0.111",
///                 "10.0.0.222",
///             },
///             DomainName = "corp.example.com",
///             Password = "avoid-plaintext-passwords",
///             Username = "Admin",
///         },
///         KmsKeyId = exampleAwsKmsKey.Arn,
///         StorageCapacity = 32,
///         SubnetIds = new[]
///         {
///             exampleAwsSubnet.Id,
///         },
///         ThroughputCapacity = 32,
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
/// 		_, err := fsx.NewWindowsFileSystem(ctx, "example", &fsx.WindowsFileSystemArgs{
/// 			SelfManagedActiveDirectory: &fsx.WindowsFileSystemSelfManagedActiveDirectoryArgs{
/// 				DnsIps: pulumi.StringArray{
/// 					pulumi.String("10.0.0.111"),
/// 					pulumi.String("10.0.0.222"),
/// 				},
/// 				DomainName: pulumi.String("corp.example.com"),
/// 				Password:   pulumi.String("avoid-plaintext-passwords"),
/// 				Username:   pulumi.String("Admin"),
/// 			},
/// 			KmsKeyId:        pulumi.Any(exampleAwsKmsKey.Arn),
/// 			StorageCapacity: pulumi.Int(32),
/// 			SubnetIds: pulumi.StringArray{
/// 				exampleAwsSubnet.Id,
/// 			},
/// 			ThroughputCapacity: pulumi.Int(32),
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
/// resource "aws_fsx_windows_file_system" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   self_managed_active_directory {
///     dns_ips     = ["10.0.0.111", "10.0.0.222"]
///     domain_name = "corp.example.com"
///     password    = "avoid-plaintext-passwords"
///     username    = "Admin"
///   }
///   kms_key_id          = exampleAwsKmsKey.arn
///   storage_capacity    = 32
///   subnet_ids          = [exampleAwsSubnet.id]
///   throughput_capacity = 32
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.fsx.WindowsFileSystem;
/// import com.pulumi.aws.fsx.WindowsFileSystemArgs;
/// import com.pulumi.aws.fsx.inputs.WindowsFileSystemSelfManagedActiveDirectoryArgs;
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
///         var example = new WindowsFileSystem("example", WindowsFileSystemArgs.builder()
///             .selfManagedActiveDirectory(WindowsFileSystemSelfManagedActiveDirectoryArgs.builder()
///                 .dnsIps(
///                     "10.0.0.111",
///                     "10.0.0.222")
///                 .domainName("corp.example.com")
///                 .password("avoid-plaintext-passwords")
///                 .username("Admin")
///                 .build())
///             .kmsKeyId(exampleAwsKmsKey.get("arn"))
///             .storageCapacity(32)
///             .subnetIds(exampleAwsSubnet.get("id"))
///             .throughputCapacity(32)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:fsx:WindowsFileSystem
///     properties:
///       selfManagedActiveDirectory:
///         dnsIps:
///           - 10.0.0.111
///           - 10.0.0.222
///         domainName: corp.example.com
///         password: avoid-plaintext-passwords
///         username: Admin
///       kmsKeyId: ${exampleAwsKmsKey.arn}
///       storageCapacity: 32
///       subnetIds:
///         - ${exampleAwsSubnet.id}
///       throughputCapacity: 32
/// ```
///
///
/// ### Using a Self-Managed Microsoft Active Directory with Secrets Manager
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.fsx.WindowsFileSystem("example", {
///     selfManagedActiveDirectory: {
///         dnsIps: [
///             "10.0.0.111",
///             "10.0.0.222",
///         ],
///         domainName: "corp.example.com",
///         domainJoinServiceAccountSecret: exampleAwsSecretsmanagerSecret.arn,
///     },
///     kmsKeyId: exampleAwsKmsKey.arn,
///     storageCapacity: 32,
///     subnetIds: [exampleAwsSubnet.id],
///     throughputCapacity: 32,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.fsx.WindowsFileSystem("example",
///     self_managed_active_directory={
///         "dns_ips": [
///             "10.0.0.111",
///             "10.0.0.222",
///         ],
///         "domain_name": "corp.example.com",
///         "domain_join_service_account_secret": example_aws_secretsmanager_secret["arn"],
///     },
///     kms_key_id=example_aws_kms_key["arn"],
///     storage_capacity=32,
///     subnet_ids=[example_aws_subnet["id"]],
///     throughput_capacity=32)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Fsx.WindowsFileSystem("example", new()
///     {
///         SelfManagedActiveDirectory = new Aws.Fsx.Inputs.WindowsFileSystemSelfManagedActiveDirectoryArgs
///         {
///             DnsIps = new[]
///             {
///                 "10.0.0.111",
///                 "10.0.0.222",
///             },
///             DomainName = "corp.example.com",
///             DomainJoinServiceAccountSecret = exampleAwsSecretsmanagerSecret.Arn,
///         },
///         KmsKeyId = exampleAwsKmsKey.Arn,
///         StorageCapacity = 32,
///         SubnetIds = new[]
///         {
///             exampleAwsSubnet.Id,
///         },
///         ThroughputCapacity = 32,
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
/// 		_, err := fsx.NewWindowsFileSystem(ctx, "example", &fsx.WindowsFileSystemArgs{
/// 			SelfManagedActiveDirectory: &fsx.WindowsFileSystemSelfManagedActiveDirectoryArgs{
/// 				DnsIps: pulumi.StringArray{
/// 					pulumi.String("10.0.0.111"),
/// 					pulumi.String("10.0.0.222"),
/// 				},
/// 				DomainName:                     pulumi.String("corp.example.com"),
/// 				DomainJoinServiceAccountSecret: pulumi.Any(exampleAwsSecretsmanagerSecret.Arn),
/// 			},
/// 			KmsKeyId:        pulumi.Any(exampleAwsKmsKey.Arn),
/// 			StorageCapacity: pulumi.Int(32),
/// 			SubnetIds: pulumi.StringArray{
/// 				exampleAwsSubnet.Id,
/// 			},
/// 			ThroughputCapacity: pulumi.Int(32),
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
/// resource "aws_fsx_windows_file_system" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   self_managed_active_directory {
///     dns_ips                            = ["10.0.0.111", "10.0.0.222"]
///     domain_name                        = "corp.example.com"
///     domain_join_service_account_secret = exampleAwsSecretsmanagerSecret.arn
///   }
///   kms_key_id          = exampleAwsKmsKey.arn
///   storage_capacity    = 32
///   subnet_ids          = [exampleAwsSubnet.id]
///   throughput_capacity = 32
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.fsx.WindowsFileSystem;
/// import com.pulumi.aws.fsx.WindowsFileSystemArgs;
/// import com.pulumi.aws.fsx.inputs.WindowsFileSystemSelfManagedActiveDirectoryArgs;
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
///         var example = new WindowsFileSystem("example", WindowsFileSystemArgs.builder()
///             .selfManagedActiveDirectory(WindowsFileSystemSelfManagedActiveDirectoryArgs.builder()
///                 .dnsIps(
///                     "10.0.0.111",
///                     "10.0.0.222")
///                 .domainName("corp.example.com")
///                 .domainJoinServiceAccountSecret(exampleAwsSecretsmanagerSecret.get("arn"))
///                 .build())
///             .kmsKeyId(exampleAwsKmsKey.get("arn"))
///             .storageCapacity(32)
///             .subnetIds(exampleAwsSubnet.get("id"))
///             .throughputCapacity(32)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:fsx:WindowsFileSystem
///     properties:
///       selfManagedActiveDirectory:
///         dnsIps:
///           - 10.0.0.111
///           - 10.0.0.222
///         domainName: corp.example.com
///         domainJoinServiceAccountSecret: ${exampleAwsSecretsmanagerSecret.arn}
///       kmsKeyId: ${exampleAwsKmsKey.arn}
///       storageCapacity: 32
///       subnetIds:
///         - ${exampleAwsSubnet.id}
///       throughputCapacity: 32
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import FSx File Systems using the `id`. For example:
///
/// ```sh
/// $ pulumi import aws:fsx/windowsFileSystem:WindowsFileSystem example fs-543ab12b1ca672f33
/// ```
///
/// Certain resource arguments, like `securityGroupIds` and the `selfManagedActiveDirectory` configuration block `password`, do not have a FSx API method for reading the information after creation. If these arguments are set in the Pulumi program on an imported resource, Pulumi will always show a difference. To workaround this behavior, either omit the argument from the Pulumi program or use `ignoreChanges` to hide the difference. For example:
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.fsx.WindowsFileSystem("example", {securityGroupIds: [exampleAwsSecurityGroup.id]}, {
///     ignoreChanges: ["securityGroupIds"],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.fsx.WindowsFileSystem("example", security_group_ids=[example_aws_security_group["id"]],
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
///     var example = new Aws.Fsx.WindowsFileSystem("example", new()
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
/// 		_, err := fsx.NewWindowsFileSystem(ctx, "example", &fsx.WindowsFileSystemArgs{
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
/// resource "aws_fsx_windows_file_system" "example" {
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
/// import com.pulumi.aws.fsx.WindowsFileSystem;
/// import com.pulumi.aws.fsx.WindowsFileSystemArgs;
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
///         var example = new WindowsFileSystem("example", WindowsFileSystemArgs.builder()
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
///     type: aws:fsx:WindowsFileSystem
///     properties:
///       securityGroupIds:
///         - ${exampleAwsSecurityGroup.id}
///     options:
///       ignoreChanges:
///         - securityGroupIds
/// ```
class WindowsFileSystem extends pulumi.CustomResource {
  /// ID for an existing Microsoft Active Directory instance that the file system should join when it's created. Cannot be specified with `selfManagedActiveDirectory`.
  late final pulumi.Output<String?> activeDirectoryId;

  /// Array DNS alias names that you want to associate with the Amazon FSx file system.  For more information, see [Working with DNS Aliases](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/managing-dns-aliases.html)
  late final pulumi.Output<List<String>?> aliases;

  /// ARN of the file system.
  late final pulumi.Output<String> arn;

  /// Configuration that Amazon FSx for Windows File Server uses to audit and log user accesses of files, folders, and file shares on the Amazon FSx for Windows File Server file system. See `auditLogConfiguration` Block for details.
  late final pulumi.Output<WindowsFileSystemAuditLogConfiguration>
  auditLogConfiguration;

  /// Number of days to retain automatic backups. Minimum of `0` and maximum of `90`. Defaults to `7`. Set to `0` to disable.
  late final pulumi.Output<int?> automaticBackupRetentionDays;

  /// ID of the source backup to create the filesystem from.
  late final pulumi.Output<String?> backupId;

  /// Whether to copy tags on the file system to backups. Defaults to `false`.
  late final pulumi.Output<bool?> copyTagsToBackups;

  /// Preferred time (in `HH:MM` format) to take daily automatic backups, in the UTC time zone.
  late final pulumi.Output<String> dailyAutomaticBackupStartTime;

  /// File system deployment type. Valid values are `MULTI_AZ_1`, `SINGLE_AZ_1` and `SINGLE_AZ_2`. Default value is `SINGLE_AZ_1`.
  late final pulumi.Output<String?> deploymentType;

  /// SSD IOPS configuration for the Amazon FSx for Windows File Server file system. See `diskIopsConfiguration` Block for details.
  late final pulumi.Output<WindowsFileSystemDiskIopsConfiguration>
  diskIopsConfiguration;

  /// DNS name for the file system, e.g., `fs-12345678.corp.example.com` (domain name matching the Active Directory domain name)
  late final pulumi.Output<String> dnsName;

  /// Map of tags to apply to the file system's final backup.
  late final pulumi.Output<Map<String, String>?> finalBackupTags;

  /// ARN for the KMS Key to encrypt the file system at rest. Defaults to an AWS managed KMS Key.
  late final pulumi.Output<String> kmsKeyId;

  /// Set of Elastic Network Interface identifiers from which the file system is accessible.
  late final pulumi.Output<List<String>> networkInterfaceIds;

  /// Network type. Valid values are `IPV4` and `DUAL`. Default value is `IPV4`.
  late final pulumi.Output<String> networkType;

  /// AWS account identifier that created the file system.
  late final pulumi.Output<String> ownerId;

  /// IP address of the primary, or preferred, file server.
  late final pulumi.Output<String> preferredFileServerIp;

  /// Subnet in which you want the preferred file server to be located. Required for when deployment type is `MULTI_AZ_1`.
  late final pulumi.Output<String> preferredSubnetId;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// For `MULTI_AZ_1` deployment types, use this endpoint when performing administrative tasks on the file system using Amazon FSx Remote PowerShell. For `SINGLE_AZ_1` deployment types, this is the DNS name of the file system.
  late final pulumi.Output<String> remoteAdministrationEndpoint;

  /// List of IDs for the security groups that apply to the specified network interfaces created for file system access. These security groups will apply to all network interfaces.
  late final pulumi.Output<List<String>?> securityGroupIds;

  /// Configuration block that Amazon FSx uses to join the Windows File Server instance to your self-managed (including on-premises) Microsoft Active Directory (AD) directory. Cannot be specified with `activeDirectoryId`. See `selfManagedActiveDirectory` Block for details.
  late final pulumi.Output<WindowsFileSystemSelfManagedActiveDirectory?>
  selfManagedActiveDirectory;

  /// When enabled, will skip the default final backup taken when the file system is deleted. This configuration must be applied separately before attempting to delete the resource to have the desired behavior. Defaults to `false`.
  late final pulumi.Output<bool?> skipFinalBackup;

  /// Storage capacity (GiB) of the file system. Minimum of 32 and maximum of 65536. If the storage type is set to `HDD` the minimum value is 2000. Required when not creating filesystem for a backup.
  late final pulumi.Output<int> storageCapacity;

  /// Storage type. Valid values are `SSD` and `HDD`. `HDD` is supported on `SINGLE_AZ_2` and `MULTI_AZ_1` Windows file system deployment types. Default value is `SSD`.
  late final pulumi.Output<String?> storageType;

  /// List of IDs for the subnets that the file system will be accessible from. To specify more than a single subnet set `deploymentType` to `MULTI_AZ_1`.
  late final pulumi.Output<List<String>> subnetIds;

  /// Map of tags to assign to the file system. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Throughput (megabytes per second) of the file system. For valid values, refer to the [AWS documentation](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/performance.html).
  ///
  /// The following arguments are optional:
  late final pulumi.Output<int> throughputCapacity;

  /// Identifier of the VPC for the file system.
  late final pulumi.Output<String> vpcId;

  /// Preferred start time (in `d:HH:MM` format) to perform weekly maintenance, in the UTC time zone.
  late final pulumi.Output<String> weeklyMaintenanceStartTime;

  /// Creates a new [WindowsFileSystem].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [WindowsFileSystem]. {@macro pulumi_fsx_windows_file_system_windows_file_system_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  WindowsFileSystem(
    String name, {
    WindowsFileSystemArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:fsx/windowsFileSystem:WindowsFileSystem',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    activeDirectoryId = registerOutput<String?>('activeDirectoryId');
    aliases = registerOutput<List<String>?>(
      'aliases',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    arn = registerOutput<String>('arn');
    auditLogConfiguration =
        registerOutput<WindowsFileSystemAuditLogConfiguration>(
          'auditLogConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            WindowsFileSystemAuditLogConfiguration.fromMap,
          ),
        );
    automaticBackupRetentionDays = registerOutput<int?>(
      'automaticBackupRetentionDays',
    );
    backupId = registerOutput<String?>('backupId');
    copyTagsToBackups = registerOutput<bool?>('copyTagsToBackups');
    dailyAutomaticBackupStartTime = registerOutput<String>(
      'dailyAutomaticBackupStartTime',
    );
    deploymentType = registerOutput<String?>('deploymentType');
    diskIopsConfiguration =
        registerOutput<WindowsFileSystemDiskIopsConfiguration>(
          'diskIopsConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            WindowsFileSystemDiskIopsConfiguration.fromMap,
          ),
        );
    dnsName = registerOutput<String>('dnsName');
    finalBackupTags = registerOutput<Map<String, String>?>(
      'finalBackupTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    kmsKeyId = registerOutput<String>('kmsKeyId');
    networkInterfaceIds = registerOutput<List<String>>(
      'networkInterfaceIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    networkType = registerOutput<String>('networkType');
    ownerId = registerOutput<String>('ownerId');
    preferredFileServerIp = registerOutput<String>('preferredFileServerIp');
    preferredSubnetId = registerOutput<String>('preferredSubnetId');
    region = registerOutput<String>('region');
    remoteAdministrationEndpoint = registerOutput<String>(
      'remoteAdministrationEndpoint',
    );
    securityGroupIds = registerOutput<List<String>?>(
      'securityGroupIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    selfManagedActiveDirectory =
        registerOutput<WindowsFileSystemSelfManagedActiveDirectory?>(
          'selfManagedActiveDirectory',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            WindowsFileSystemSelfManagedActiveDirectory.fromMap,
          ),
        );
    skipFinalBackup = registerOutput<bool?>('skipFinalBackup');
    storageCapacity = registerOutput<int>('storageCapacity');
    storageType = registerOutput<String?>('storageType');
    subnetIds = registerOutput<List<String>>(
      'subnetIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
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
    throughputCapacity = registerOutput<int>('throughputCapacity');
    vpcId = registerOutput<String>('vpcId');
    weeklyMaintenanceStartTime = registerOutput<String>(
      'weeklyMaintenanceStartTime',
    );
  }

  /// Gets an existing [WindowsFileSystem] resource's state with the given [name] and [id].
  static WindowsFileSystem get(
    String name,
    pulumi.Input<String> id, {
    WindowsFileSystemState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return WindowsFileSystem._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  WindowsFileSystem._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:fsx/windowsFileSystem:WindowsFileSystem',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    activeDirectoryId = registerOutput<String?>('activeDirectoryId');
    aliases = registerOutput<List<String>?>(
      'aliases',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    arn = registerOutput<String>('arn');
    auditLogConfiguration =
        registerOutput<WindowsFileSystemAuditLogConfiguration>(
          'auditLogConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            WindowsFileSystemAuditLogConfiguration.fromMap,
          ),
        );
    automaticBackupRetentionDays = registerOutput<int?>(
      'automaticBackupRetentionDays',
    );
    backupId = registerOutput<String?>('backupId');
    copyTagsToBackups = registerOutput<bool?>('copyTagsToBackups');
    dailyAutomaticBackupStartTime = registerOutput<String>(
      'dailyAutomaticBackupStartTime',
    );
    deploymentType = registerOutput<String?>('deploymentType');
    diskIopsConfiguration =
        registerOutput<WindowsFileSystemDiskIopsConfiguration>(
          'diskIopsConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            WindowsFileSystemDiskIopsConfiguration.fromMap,
          ),
        );
    dnsName = registerOutput<String>('dnsName');
    finalBackupTags = registerOutput<Map<String, String>?>(
      'finalBackupTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    kmsKeyId = registerOutput<String>('kmsKeyId');
    networkInterfaceIds = registerOutput<List<String>>(
      'networkInterfaceIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    networkType = registerOutput<String>('networkType');
    ownerId = registerOutput<String>('ownerId');
    preferredFileServerIp = registerOutput<String>('preferredFileServerIp');
    preferredSubnetId = registerOutput<String>('preferredSubnetId');
    region = registerOutput<String>('region');
    remoteAdministrationEndpoint = registerOutput<String>(
      'remoteAdministrationEndpoint',
    );
    securityGroupIds = registerOutput<List<String>?>(
      'securityGroupIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    selfManagedActiveDirectory =
        registerOutput<WindowsFileSystemSelfManagedActiveDirectory?>(
          'selfManagedActiveDirectory',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            WindowsFileSystemSelfManagedActiveDirectory.fromMap,
          ),
        );
    skipFinalBackup = registerOutput<bool?>('skipFinalBackup');
    storageCapacity = registerOutput<int>('storageCapacity');
    storageType = registerOutput<String?>('storageType');
    subnetIds = registerOutput<List<String>>(
      'subnetIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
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
    throughputCapacity = registerOutput<int>('throughputCapacity');
    vpcId = registerOutput<String>('vpcId');
    weeklyMaintenanceStartTime = registerOutput<String>(
      'weeklyMaintenanceStartTime',
    );
  }

  /// Creates a typed reference to an existing [WindowsFileSystem] resource.
  WindowsFileSystem.reference(String urn)
    : super(
        'aws:fsx/windowsFileSystem:WindowsFileSystem',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    activeDirectoryId = registerOutput<String?>('activeDirectoryId');
    aliases = registerOutput<List<String>?>(
      'aliases',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    arn = registerOutput<String>('arn');
    auditLogConfiguration =
        registerOutput<WindowsFileSystemAuditLogConfiguration>(
          'auditLogConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            WindowsFileSystemAuditLogConfiguration.fromMap,
          ),
        );
    automaticBackupRetentionDays = registerOutput<int?>(
      'automaticBackupRetentionDays',
    );
    backupId = registerOutput<String?>('backupId');
    copyTagsToBackups = registerOutput<bool?>('copyTagsToBackups');
    dailyAutomaticBackupStartTime = registerOutput<String>(
      'dailyAutomaticBackupStartTime',
    );
    deploymentType = registerOutput<String?>('deploymentType');
    diskIopsConfiguration =
        registerOutput<WindowsFileSystemDiskIopsConfiguration>(
          'diskIopsConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            WindowsFileSystemDiskIopsConfiguration.fromMap,
          ),
        );
    dnsName = registerOutput<String>('dnsName');
    finalBackupTags = registerOutput<Map<String, String>?>(
      'finalBackupTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    kmsKeyId = registerOutput<String>('kmsKeyId');
    networkInterfaceIds = registerOutput<List<String>>(
      'networkInterfaceIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    networkType = registerOutput<String>('networkType');
    ownerId = registerOutput<String>('ownerId');
    preferredFileServerIp = registerOutput<String>('preferredFileServerIp');
    preferredSubnetId = registerOutput<String>('preferredSubnetId');
    region = registerOutput<String>('region');
    remoteAdministrationEndpoint = registerOutput<String>(
      'remoteAdministrationEndpoint',
    );
    securityGroupIds = registerOutput<List<String>?>(
      'securityGroupIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    selfManagedActiveDirectory =
        registerOutput<WindowsFileSystemSelfManagedActiveDirectory?>(
          'selfManagedActiveDirectory',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            WindowsFileSystemSelfManagedActiveDirectory.fromMap,
          ),
        );
    skipFinalBackup = registerOutput<bool?>('skipFinalBackup');
    storageCapacity = registerOutput<int>('storageCapacity');
    storageType = registerOutput<String?>('storageType');
    subnetIds = registerOutput<List<String>>(
      'subnetIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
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
    throughputCapacity = registerOutput<int>('throughputCapacity');
    vpcId = registerOutput<String>('vpcId');
    weeklyMaintenanceStartTime = registerOutput<String>(
      'weeklyMaintenanceStartTime',
    );
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;

import 'caches_iscsi_volume_args.dart';
import 'caches_iscsi_volume_state.dart';

/// Manages an AWS Storage Gateway cached iSCSI volume.
///
/// &gt; **NOTE:** The gateway must have cache added (e.g., via the `aws.storagegateway.Cache` resource) before creating volumes otherwise the Storage Gateway API will return an error.
///
/// &gt; **NOTE:** The gateway must have an upload buffer added (e.g., via the `aws.storagegateway.UploadBuffer` resource) before the volume is operational to clients, however the Storage Gateway API will allow volume creation without error in that case and return volume status as `UPLOAD BUFFER NOT CONFIGURED`.
///
/// ## Example Usage
///
/// &gt; **NOTE:** These examples are referencing the `aws.storagegateway.Cache` resource `gatewayArn` attribute to ensure Terraform properly adds cache before creating the volume. If you are not using this method, you may need to declare an explicit dependency (e.g., via `dependsOn = [aws_storagegateway_cache.example]`) to ensure proper ordering.
///
/// ### Create Empty Cached iSCSI Volume
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.storagegateway.CachesIscsiVolume("example", {
///     gatewayArn: exampleAwsStoragegatewayCache.gatewayArn,
///     networkInterfaceId: exampleAwsInstance.privateIp,
///     targetName: "example",
///     volumeSizeInBytes: 5368709120,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.storagegateway.CachesIscsiVolume("example",
///     gateway_arn=example_aws_storagegateway_cache["gatewayArn"],
///     network_interface_id=example_aws_instance["privateIp"],
///     target_name="example",
///     volume_size_in_bytes=int(5368709120))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.StorageGateway.CachesIscsiVolume("example", new()
///     {
///         GatewayArn = exampleAwsStoragegatewayCache.GatewayArn,
///         NetworkInterfaceId = exampleAwsInstance.PrivateIp,
///         TargetName = "example",
///         VolumeSizeInBytes = (int)5368709120,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/storagegateway"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := storagegateway.NewCachesIscsiVolume(ctx, "example", &storagegateway.CachesIscsiVolumeArgs{
/// 			GatewayArn:         pulumi.Any(exampleAwsStoragegatewayCache.GatewayArn),
/// 			NetworkInterfaceId: pulumi.Any(exampleAwsInstance.PrivateIp),
/// 			TargetName:         pulumi.String("example"),
/// 			VolumeSizeInBytes:  pulumi.Int(5368709120),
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
/// resource "aws_storagegateway_caches_iscsi_volume" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   gateway_arn          = exampleAwsStoragegatewayCache.gatewayArn
///   network_interface_id = exampleAwsInstance.privateIp
///   target_name          = "example"
///   volume_size_in_bytes = 5368709120 # 5 GB
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.storagegateway.CachesIscsiVolume;
/// import com.pulumi.aws.storagegateway.CachesIscsiVolumeArgs;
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
///         var example = new CachesIscsiVolume("example", CachesIscsiVolumeArgs.builder()
///             .gatewayArn(exampleAwsStoragegatewayCache.get("gatewayArn"))
///             .networkInterfaceId(exampleAwsInstance.get("privateIp"))
///             .targetName("example")
///             .volumeSizeInBytes(5368709120)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:storagegateway:CachesIscsiVolume
///     properties:
///       gatewayArn: ${exampleAwsStoragegatewayCache.gatewayArn}
///       networkInterfaceId: ${exampleAwsInstance.privateIp}
///       targetName: example
///       volumeSizeInBytes: 5.36870912e+09 # 5 GB
/// ```
///
///
/// ### Create Cached iSCSI Volume From Snapshot
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.storagegateway.CachesIscsiVolume("example", {
///     gatewayArn: exampleAwsStoragegatewayCache.gatewayArn,
///     networkInterfaceId: exampleAwsInstance.privateIp,
///     snapshotId: exampleAwsEbsSnapshot.id,
///     targetName: "example",
///     volumeSizeInBytes: Number(exampleAwsEbsSnapshot.volumeSize) * 1024 * 1024 * 1024,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.storagegateway.CachesIscsiVolume("example",
///     gateway_arn=example_aws_storagegateway_cache["gatewayArn"],
///     network_interface_id=example_aws_instance["privateIp"],
///     snapshot_id=example_aws_ebs_snapshot["id"],
///     target_name="example",
///     volume_size_in_bytes=int(float(example_aws_ebs_snapshot["volumeSize"]) * float(1024) * float(1024) * float(1024)))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.StorageGateway.CachesIscsiVolume("example", new()
///     {
///         GatewayArn = exampleAwsStoragegatewayCache.GatewayArn,
///         NetworkInterfaceId = exampleAwsInstance.PrivateIp,
///         SnapshotId = exampleAwsEbsSnapshot.Id,
///         TargetName = "example",
///         VolumeSizeInBytes = (int)(double.Parse(exampleAwsEbsSnapshot.VolumeSize, System.Globalization.CultureInfo.InvariantCulture) * 1024.0 * 1024.0 * 1024.0),
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/storagegateway"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := storagegateway.NewCachesIscsiVolume(ctx, "example", &storagegateway.CachesIscsiVolumeArgs{
/// 			GatewayArn:         pulumi.Any(exampleAwsStoragegatewayCache.GatewayArn),
/// 			NetworkInterfaceId: pulumi.Any(exampleAwsInstance.PrivateIp),
/// 			SnapshotId:         pulumi.Any(exampleAwsEbsSnapshot.Id),
/// 			TargetName:         pulumi.String("example"),
/// 			VolumeSizeInBytes:  int(exampleAwsEbsSnapshot.VolumeSize * 1024 * 1024 * 1024),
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
/// resource "aws_storagegateway_caches_iscsi_volume" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   gateway_arn          = exampleAwsStoragegatewayCache.gatewayArn
///   network_interface_id = exampleAwsInstance.privateIp
///   snapshot_id          = exampleAwsEbsSnapshot.id
///   target_name          = "example"
///   volume_size_in_bytes = exampleAwsEbsSnapshot.volumeSize * 1024 * 1024 * 1024
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.storagegateway.CachesIscsiVolume;
/// import com.pulumi.aws.storagegateway.CachesIscsiVolumeArgs;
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
///         var example = new CachesIscsiVolume("example", CachesIscsiVolumeArgs.builder()
///             .gatewayArn(exampleAwsStoragegatewayCache.get("gatewayArn"))
///             .networkInterfaceId(exampleAwsInstance.get("privateIp"))
///             .snapshotId(exampleAwsEbsSnapshot.get("id"))
///             .targetName("example")
///             .volumeSizeInBytes(((Number) exampleAwsEbsSnapshot.get("volumeSize")).doubleValue() * 1024 * 1024 * 1024)
///             .build());
///
///     }
/// }
/// ```
///
///
/// ### Create Cached iSCSI Volume From Source Volume
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.storagegateway.CachesIscsiVolume("example", {
///     gatewayArn: exampleAwsStoragegatewayCache.gatewayArn,
///     networkInterfaceId: exampleAwsInstance.privateIp,
///     sourceVolumeArn: existing.arn,
///     targetName: "example",
///     volumeSizeInBytes: existing.volumeSizeInBytes,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.storagegateway.CachesIscsiVolume("example",
///     gateway_arn=example_aws_storagegateway_cache["gatewayArn"],
///     network_interface_id=example_aws_instance["privateIp"],
///     source_volume_arn=existing["arn"],
///     target_name="example",
///     volume_size_in_bytes=existing["volumeSizeInBytes"])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.StorageGateway.CachesIscsiVolume("example", new()
///     {
///         GatewayArn = exampleAwsStoragegatewayCache.GatewayArn,
///         NetworkInterfaceId = exampleAwsInstance.PrivateIp,
///         SourceVolumeArn = existing.Arn,
///         TargetName = "example",
///         VolumeSizeInBytes = existing.VolumeSizeInBytes,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/storagegateway"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := storagegateway.NewCachesIscsiVolume(ctx, "example", &storagegateway.CachesIscsiVolumeArgs{
/// 			GatewayArn:         pulumi.Any(exampleAwsStoragegatewayCache.GatewayArn),
/// 			NetworkInterfaceId: pulumi.Any(exampleAwsInstance.PrivateIp),
/// 			SourceVolumeArn:    pulumi.Any(existing.Arn),
/// 			TargetName:         pulumi.String("example"),
/// 			VolumeSizeInBytes:  pulumi.Any(existing.VolumeSizeInBytes),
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
/// resource "aws_storagegateway_caches_iscsi_volume" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   gateway_arn          = exampleAwsStoragegatewayCache.gatewayArn
///   network_interface_id = exampleAwsInstance.privateIp
///   source_volume_arn    = existing.arn
///   target_name          = "example"
///   volume_size_in_bytes = existing.volumeSizeInBytes
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.storagegateway.CachesIscsiVolume;
/// import com.pulumi.aws.storagegateway.CachesIscsiVolumeArgs;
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
///         var example = new CachesIscsiVolume("example", CachesIscsiVolumeArgs.builder()
///             .gatewayArn(exampleAwsStoragegatewayCache.get("gatewayArn"))
///             .networkInterfaceId(exampleAwsInstance.get("privateIp"))
///             .sourceVolumeArn(existing.get("arn"))
///             .targetName("example")
///             .volumeSizeInBytes(existing.get("volumeSizeInBytes"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:storagegateway:CachesIscsiVolume
///     properties:
///       gatewayArn: ${exampleAwsStoragegatewayCache.gatewayArn}
///       networkInterfaceId: ${exampleAwsInstance.privateIp}
///       sourceVolumeArn: ${existing.arn}
///       targetName: example
///       volumeSizeInBytes: ${existing.volumeSizeInBytes}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import `aws.storagegateway.CachesIscsiVolume` using the volume ARN. For example:
///
/// ```sh
/// $ pulumi import aws:storagegateway/cachesIscsiVolume:CachesIscsiVolume example arn:aws:storagegateway:us-east-1:123456789012:gateway/sgw-12345678/volume/vol-12345678
/// ```
class CachesIscsiVolume extends pulumi.CustomResource {
  /// Volume ARN, e.g., `arn:aws:storagegateway:us-east-1:123456789012:gateway/sgw-12345678/volume/vol-12345678`.
  late final pulumi.Output<String> arn;

  /// Whether mutual CHAP is enabled for the iSCSI target.
  late final pulumi.Output<bool> chapEnabled;

  /// ARN of the gateway.
  late final pulumi.Output<String> gatewayArn;

  /// Set to `true` to use Amazon S3 server side encryption with your own AWS KMS key, or `false` to use a key managed by Amazon S3.
  late final pulumi.Output<bool?> kmsEncrypted;

  /// ARN of the AWS KMS key used for Amazon S3 server side encryption. Is required when `kmsEncrypted` is set.
  late final pulumi.Output<String?> kmsKey;

  /// Logical disk number.
  late final pulumi.Output<int> lunNumber;

  /// The network interface of the gateway on which to expose the iSCSI target. Only IPv4 addresses are accepted.
  late final pulumi.Output<String> networkInterfaceId;

  /// The port used to communicate with iSCSI targets.
  late final pulumi.Output<int> networkInterfacePort;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// The snapshot ID of the snapshot to restore as the new cached volumeE.g., `snap-1122aabb`.
  late final pulumi.Output<String?> snapshotId;

  /// The ARN for an existing volume. Specifying this ARN makes the new volume into an exact copy of the specified existing volume's latest recovery point. The `volumeSizeInBytes` value for this new volume must be equal to or larger than the size of the existing volume, in bytes.
  late final pulumi.Output<String?> sourceVolumeArn;

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Target ARN, e.g., `arn:aws:storagegateway:us-east-1:123456789012:gateway/sgw-12345678/target/iqn.1997-05.com.amazon:TargetName`.
  late final pulumi.Output<String> targetArn;

  /// The name of the iSCSI target used by initiators to connect to the target and as a suffix for the target ARN. The target name must be unique across all volumes of a gateway.
  late final pulumi.Output<String> targetName;

  /// Volume ARN, e.g., `arn:aws:storagegateway:us-east-1:123456789012:gateway/sgw-12345678/volume/vol-12345678`.
  late final pulumi.Output<String> volumeArn;

  /// Volume ID, e.g., `vol-12345678`.
  late final pulumi.Output<String> volumeId;

  /// The size of the volume in bytes.
  late final pulumi.Output<int> volumeSizeInBytes;

  /// Creates a new [CachesIscsiVolume].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [CachesIscsiVolume]. {@macro pulumi_storagegateway_caches_iscsi_volume_caches_iscsi_volume_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  CachesIscsiVolume(
    String name, {
    CachesIscsiVolumeArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:storagegateway/cachesIscsiVolume:CachesIscsiVolume',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    chapEnabled = registerOutput<bool>('chapEnabled');
    gatewayArn = registerOutput<String>('gatewayArn');
    kmsEncrypted = registerOutput<bool?>('kmsEncrypted');
    kmsKey = registerOutput<String?>('kmsKey');
    lunNumber = registerOutput<int>('lunNumber');
    networkInterfaceId = registerOutput<String>('networkInterfaceId');
    networkInterfacePort = registerOutput<int>('networkInterfacePort');
    region = registerOutput<String>('region');
    snapshotId = registerOutput<String?>('snapshotId');
    sourceVolumeArn = registerOutput<String?>('sourceVolumeArn');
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
    targetArn = registerOutput<String>('targetArn');
    targetName = registerOutput<String>('targetName');
    volumeArn = registerOutput<String>('volumeArn');
    volumeId = registerOutput<String>('volumeId');
    volumeSizeInBytes = registerOutput<int>('volumeSizeInBytes');
  }

  /// Gets an existing [CachesIscsiVolume] resource's state with the given [name] and [id].
  static CachesIscsiVolume get(
    String name,
    pulumi.Input<String> id, {
    CachesIscsiVolumeState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return CachesIscsiVolume._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  CachesIscsiVolume._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:storagegateway/cachesIscsiVolume:CachesIscsiVolume',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    chapEnabled = registerOutput<bool>('chapEnabled');
    gatewayArn = registerOutput<String>('gatewayArn');
    kmsEncrypted = registerOutput<bool?>('kmsEncrypted');
    kmsKey = registerOutput<String?>('kmsKey');
    lunNumber = registerOutput<int>('lunNumber');
    networkInterfaceId = registerOutput<String>('networkInterfaceId');
    networkInterfacePort = registerOutput<int>('networkInterfacePort');
    region = registerOutput<String>('region');
    snapshotId = registerOutput<String?>('snapshotId');
    sourceVolumeArn = registerOutput<String?>('sourceVolumeArn');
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
    targetArn = registerOutput<String>('targetArn');
    targetName = registerOutput<String>('targetName');
    volumeArn = registerOutput<String>('volumeArn');
    volumeId = registerOutput<String>('volumeId');
    volumeSizeInBytes = registerOutput<int>('volumeSizeInBytes');
  }

  /// Creates a typed reference to an existing [CachesIscsiVolume] resource.
  CachesIscsiVolume.reference(String urn)
    : super(
        'aws:storagegateway/cachesIscsiVolume:CachesIscsiVolume',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    chapEnabled = registerOutput<bool>('chapEnabled');
    gatewayArn = registerOutput<String>('gatewayArn');
    kmsEncrypted = registerOutput<bool?>('kmsEncrypted');
    kmsKey = registerOutput<String?>('kmsKey');
    lunNumber = registerOutput<int>('lunNumber');
    networkInterfaceId = registerOutput<String>('networkInterfaceId');
    networkInterfacePort = registerOutput<int>('networkInterfacePort');
    region = registerOutput<String>('region');
    snapshotId = registerOutput<String?>('snapshotId');
    sourceVolumeArn = registerOutput<String?>('sourceVolumeArn');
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
    targetArn = registerOutput<String>('targetArn');
    targetName = registerOutput<String>('targetName');
    volumeArn = registerOutput<String>('volumeArn');
    volumeId = registerOutput<String>('volumeId');
    volumeSizeInBytes = registerOutput<int>('volumeSizeInBytes');
  }
}

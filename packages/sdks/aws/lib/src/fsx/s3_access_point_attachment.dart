import 'package:pulumi/pulumi.dart' as pulumi;
import 's3_access_point_attachment_args.dart';
import 's3_access_point_attachment_ontap_configuration.dart';
import 's3_access_point_attachment_openzfs_configuration.dart';
import 's3_access_point_attachment_s3_access_point.dart';
import 's3_access_point_attachment_state.dart';
import 's3_access_point_attachment_timeouts.dart';

/// Manages an Amazon FSx S3 Access Point attachment.
///
/// ## Example Usage
///
/// ### FSx for OpenZFS
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.fsx.S3AccessPointAttachment("example", {
///     openzfsConfiguration: {
///         fileSystemIdentity: {
///             posixUser: {
///                 uid: 1001,
///                 gid: 1001,
///             },
///             type: "POSIX",
///         },
///         volumeId: exampleAwsFsxOpenzfsVolume.id,
///     },
///     name: "example-attachment",
///     type: "OPENZFS",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.fsx.S3AccessPointAttachment("example",
///     openzfs_configuration={
///         "file_system_identity": {
///             "posix_user": {
///                 "uid": 1001,
///                 "gid": 1001,
///             },
///             "type": "POSIX",
///         },
///         "volume_id": example_aws_fsx_openzfs_volume["id"],
///     },
///     name="example-attachment",
///     type="OPENZFS")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Fsx.S3AccessPointAttachment("example", new()
///     {
///         OpenzfsConfiguration = new Aws.Fsx.Inputs.S3AccessPointAttachmentOpenzfsConfigurationArgs
///         {
///             FileSystemIdentity = new Aws.Fsx.Inputs.S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityArgs
///             {
///                 PosixUser = new Aws.Fsx.Inputs.S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityPosixUserArgs
///                 {
///                     Uid = 1001,
///                     Gid = 1001,
///                 },
///                 Type = "POSIX",
///             },
///             VolumeId = exampleAwsFsxOpenzfsVolume.Id,
///         },
///         Name = "example-attachment",
///         Type = "OPENZFS",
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
/// 		_, err := fsx.NewS3AccessPointAttachment(ctx, "example", &fsx.S3AccessPointAttachmentArgs{
/// 			OpenzfsConfiguration: &fsx.S3AccessPointAttachmentOpenzfsConfigurationArgs{
/// 				FileSystemIdentity: &fsx.S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityArgs{
/// 					PosixUser: &fsx.S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityPosixUserArgs{
/// 						Uid: pulumi.Int(1001),
/// 						Gid: pulumi.Int(1001),
/// 					},
/// 					Type: pulumi.String("POSIX"),
/// 				},
/// 				VolumeId: pulumi.Any(exampleAwsFsxOpenzfsVolume.Id),
/// 			},
/// 			Name: pulumi.String("example-attachment"),
/// 			Type: pulumi.String("OPENZFS"),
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
/// resource "aws_fsx_s3_access_point_attachment" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   openzfs_configuration {
///     file_system_identity {
///       posix_user {
///         uid = 1001
///         gid = 1001
///       }
///       type = "POSIX"
///     }
///     volume_id = exampleAwsFsxOpenzfsVolume.id
///   }
///   name = "example-attachment"
///   type = "OPENZFS"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.fsx.S3AccessPointAttachment;
/// import com.pulumi.aws.fsx.S3AccessPointAttachmentArgs;
/// import com.pulumi.aws.fsx.inputs.S3AccessPointAttachmentOpenzfsConfigurationArgs;
/// import com.pulumi.aws.fsx.inputs.S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityArgs;
/// import com.pulumi.aws.fsx.inputs.S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityPosixUserArgs;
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
///         var example = new S3AccessPointAttachment("example", S3AccessPointAttachmentArgs.builder()
///             .openzfsConfiguration(S3AccessPointAttachmentOpenzfsConfigurationArgs.builder()
///                 .fileSystemIdentity(S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityArgs.builder()
///                     .posixUser(S3AccessPointAttachmentOpenzfsConfigurationFileSystemIdentityPosixUserArgs.builder()
///                         .uid(1001)
///                         .gid(1001)
///                         .build())
///                     .type("POSIX")
///                     .build())
///                 .volumeId(exampleAwsFsxOpenzfsVolume.get("id"))
///                 .build())
///             .name("example-attachment")
///             .type("OPENZFS")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:fsx:S3AccessPointAttachment
///     properties:
///       openzfsConfiguration:
///         fileSystemIdentity:
///           posixUser:
///             uid: 1001
///             gid: 1001
///           type: POSIX
///         volumeId: ${exampleAwsFsxOpenzfsVolume.id}
///       name: example-attachment
///       type: OPENZFS
/// ```
///
///
/// ### FSx for NetApp ONTAP
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.fsx.S3AccessPointAttachment("example", {
///     ontapConfiguration: {
///         fileSystemIdentity: {
///             unixUser: {
///                 name: "root",
///             },
///             type: "UNIX",
///         },
///         volumeId: exampleAwsFsxOntapVolume.id,
///     },
///     name: "example-attachment",
///     type: "ONTAP",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.fsx.S3AccessPointAttachment("example",
///     ontap_configuration={
///         "file_system_identity": {
///             "unix_user": {
///                 "name": "root",
///             },
///             "type": "UNIX",
///         },
///         "volume_id": example_aws_fsx_ontap_volume["id"],
///     },
///     name="example-attachment",
///     type="ONTAP")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Fsx.S3AccessPointAttachment("example", new()
///     {
///         OntapConfiguration = new Aws.Fsx.Inputs.S3AccessPointAttachmentOntapConfigurationArgs
///         {
///             FileSystemIdentity = new Aws.Fsx.Inputs.S3AccessPointAttachmentOntapConfigurationFileSystemIdentityArgs
///             {
///                 UnixUser = new Aws.Fsx.Inputs.S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUserArgs
///                 {
///                     Name = "root",
///                 },
///                 Type = "UNIX",
///             },
///             VolumeId = exampleAwsFsxOntapVolume.Id,
///         },
///         Name = "example-attachment",
///         Type = "ONTAP",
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
/// 		_, err := fsx.NewS3AccessPointAttachment(ctx, "example", &fsx.S3AccessPointAttachmentArgs{
/// 			OntapConfiguration: &fsx.S3AccessPointAttachmentOntapConfigurationArgs{
/// 				FileSystemIdentity: &fsx.S3AccessPointAttachmentOntapConfigurationFileSystemIdentityArgs{
/// 					UnixUser: &fsx.S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUserArgs{
/// 						Name: pulumi.String("root"),
/// 					},
/// 					Type: pulumi.String("UNIX"),
/// 				},
/// 				VolumeId: pulumi.Any(exampleAwsFsxOntapVolume.Id),
/// 			},
/// 			Name: pulumi.String("example-attachment"),
/// 			Type: pulumi.String("ONTAP"),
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
/// resource "aws_fsx_s3_access_point_attachment" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   ontap_configuration {
///     file_system_identity {
///       unix_user {
///         name = "root"
///       }
///       type = "UNIX"
///     }
///     volume_id = exampleAwsFsxOntapVolume.id
///   }
///   name = "example-attachment"
///   type = "ONTAP"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.fsx.S3AccessPointAttachment;
/// import com.pulumi.aws.fsx.S3AccessPointAttachmentArgs;
/// import com.pulumi.aws.fsx.inputs.S3AccessPointAttachmentOntapConfigurationArgs;
/// import com.pulumi.aws.fsx.inputs.S3AccessPointAttachmentOntapConfigurationFileSystemIdentityArgs;
/// import com.pulumi.aws.fsx.inputs.S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUserArgs;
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
///         var example = new S3AccessPointAttachment("example", S3AccessPointAttachmentArgs.builder()
///             .ontapConfiguration(S3AccessPointAttachmentOntapConfigurationArgs.builder()
///                 .fileSystemIdentity(S3AccessPointAttachmentOntapConfigurationFileSystemIdentityArgs.builder()
///                     .unixUser(S3AccessPointAttachmentOntapConfigurationFileSystemIdentityUnixUserArgs.builder()
///                         .name("root")
///                         .build())
///                     .type("UNIX")
///                     .build())
///                 .volumeId(exampleAwsFsxOntapVolume.get("id"))
///                 .build())
///             .name("example-attachment")
///             .type("ONTAP")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:fsx:S3AccessPointAttachment
///     properties:
///       ontapConfiguration:
///         fileSystemIdentity:
///           unixUser:
///             name: root
///           type: UNIX
///         volumeId: ${exampleAwsFsxOntapVolume.id}
///       name: example-attachment
///       type: ONTAP
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import FSx S3 Access Point attachments using the `name`. For example:
///
/// ```sh
/// $ pulumi import aws:fsx/s3AccessPointAttachment:S3AccessPointAttachment example example-attachment
/// ```
class S3AccessPointAttachment extends pulumi.CustomResource {
  /// Name of the S3 access point.
  late final pulumi.Output<String> name;
  /// Configuration to use when creating and attaching an S3 access point to an FSx for NetApp ONTAP volume. Exactly one of `ontapConfiguration` or `openzfsConfiguration` must be specified. See `ontapConfiguration` Block for details.
  late final pulumi.Output<S3AccessPointAttachmentOntapConfiguration?> ontapConfiguration;
  /// Configuration to use when creating and attaching an S3 access point to an FSx for OpenZFS volume. Exactly one of `ontapConfiguration` or `openzfsConfiguration` must be specified. See `openzfsConfiguration` Block for details.
  late final pulumi.Output<S3AccessPointAttachmentOpenzfsConfiguration?> openzfsConfiguration;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// S3 access point configuration. See `s3AccessPoint` Block for details.
  late final pulumi.Output<S3AccessPointAttachmentS3AccessPoint?> s3AccessPoint;
  /// S3 access point's alias.
  late final pulumi.Output<String> s3AccessPointAlias;
  /// S3 access point's ARN.
  late final pulumi.Output<String> s3AccessPointArn;
  late final pulumi.Output<S3AccessPointAttachmentTimeouts?> timeouts;
  /// Type of S3 access point. Valid values: `ONTAP`, `OPENZFS`.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> type;

  /// Creates a new [S3AccessPointAttachment].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [S3AccessPointAttachment]. {@macro pulumi_fsx_s3_access_point_attachment_s3_access_point_attachment_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  S3AccessPointAttachment(
    String name, {
    S3AccessPointAttachmentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:fsx/s3AccessPointAttachment:S3AccessPointAttachment',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.56.0').merge(options),
        ) {
    this.name = registerOutput<String>('name');
    ontapConfiguration = registerOutput<S3AccessPointAttachmentOntapConfiguration?>('ontapConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentOntapConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    openzfsConfiguration = registerOutput<S3AccessPointAttachmentOpenzfsConfiguration?>('openzfsConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentOpenzfsConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    s3AccessPoint = registerOutput<S3AccessPointAttachmentS3AccessPoint?>('s3AccessPoint', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentS3AccessPoint.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    s3AccessPointAlias = registerOutput<String>('s3AccessPointAlias');
    s3AccessPointArn = registerOutput<String>('s3AccessPointArn');
    timeouts = registerOutput<S3AccessPointAttachmentTimeouts?>('timeouts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    type = registerOutput<String>('type');
  }

  /// Gets an existing [S3AccessPointAttachment] resource's state with the given [name] and [id].
  static S3AccessPointAttachment get(
    String name,
    pulumi.Input<String> id, {
    S3AccessPointAttachmentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return S3AccessPointAttachment._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  S3AccessPointAttachment._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:fsx/s3AccessPointAttachment:S3AccessPointAttachment',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    this.name = registerOutput<String>('name');
    ontapConfiguration = registerOutput<S3AccessPointAttachmentOntapConfiguration?>('ontapConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentOntapConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    openzfsConfiguration = registerOutput<S3AccessPointAttachmentOpenzfsConfiguration?>('openzfsConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentOpenzfsConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    s3AccessPoint = registerOutput<S3AccessPointAttachmentS3AccessPoint?>('s3AccessPoint', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentS3AccessPoint.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    s3AccessPointAlias = registerOutput<String>('s3AccessPointAlias');
    s3AccessPointArn = registerOutput<String>('s3AccessPointArn');
    timeouts = registerOutput<S3AccessPointAttachmentTimeouts?>('timeouts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [S3AccessPointAttachment] resource.
  S3AccessPointAttachment.reference(String urn)
    : super(
        'aws:fsx/s3AccessPointAttachment:S3AccessPointAttachment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    this.name = registerOutput<String>('name');
    ontapConfiguration = registerOutput<S3AccessPointAttachmentOntapConfiguration?>('ontapConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentOntapConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    openzfsConfiguration = registerOutput<S3AccessPointAttachmentOpenzfsConfiguration?>('openzfsConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentOpenzfsConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    region = registerOutput<String>('region');
    s3AccessPoint = registerOutput<S3AccessPointAttachmentS3AccessPoint?>('s3AccessPoint', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentS3AccessPoint.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    s3AccessPointAlias = registerOutput<String>('s3AccessPointAlias');
    s3AccessPointArn = registerOutput<String>('s3AccessPointArn');
    timeouts = registerOutput<S3AccessPointAttachmentTimeouts?>('timeouts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return S3AccessPointAttachmentTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    type = registerOutput<String>('type');
  }
}

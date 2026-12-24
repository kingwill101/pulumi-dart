import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_args.dart';
import 'channel_state.dart';

/// Resource for managing an AWS IVS (Interactive Video) Channel.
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
/// const example = new aws.ivs.Channel("example", {name: "channel-1"});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ivs.Channel("example", name="channel-1")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Ivs.Channel("example", new()
///     {
///         Name = "channel-1",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ivs"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := ivs.NewChannel(ctx, "example", &ivs.ChannelArgs{
/// 			Name: pulumi.String("channel-1"),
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
/// resource "aws_ivs_channel" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name = "channel-1"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ivs.Channel;
/// import com.pulumi.aws.ivs.ChannelArgs;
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
///         var example = new Channel("example", ChannelArgs.builder()
///             .name("channel-1")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ivs:Channel
///     properties:
///       name: channel-1
/// ```
///
///
/// ### With Recording Configuration
///
/// This example records broadcasts from the channel to an S3 bucket. To start streaming, configure streaming software with the channel's `ingestEndpoint` and the stream key from the `aws.ivs.getStreamKey` data source.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.s3.Bucket("example", {bucketPrefix: "example-ivs-recordings-"});
/// const exampleRecordingConfiguration = new aws.ivs.RecordingConfiguration("example", {
///     destinationConfiguration: {
///         s3: {
///             bucketName: example.id,
///         },
///     },
///     name: "example",
/// });
/// const exampleChannel = new aws.ivs.Channel("example", {
///     name: "example",
///     recordingConfigurationArn: exampleRecordingConfiguration.arn,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.s3.Bucket("example", bucket_prefix="example-ivs-recordings-")
/// example_recording_configuration = aws.ivs.RecordingConfiguration("example",
///     destination_configuration={
///         "s3": {
///             "bucket_name": example.id,
///         },
///     },
///     name="example")
/// example_channel = aws.ivs.Channel("example",
///     name="example",
///     recording_configuration_arn=example_recording_configuration.arn)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.S3.Bucket("example", new()
///     {
///         BucketPrefix = "example-ivs-recordings-",
///     });
///
///     var exampleRecordingConfiguration = new Aws.Ivs.RecordingConfiguration("example", new()
///     {
///         DestinationConfiguration = new Aws.Ivs.Inputs.RecordingConfigurationDestinationConfigurationArgs
///         {
///             S3 = new Aws.Ivs.Inputs.RecordingConfigurationDestinationConfigurationS3Args
///             {
///                 BucketName = example.Id,
///             },
///         },
///         Name = "example",
///     });
///
///     var exampleChannel = new Aws.Ivs.Channel("example", new()
///     {
///         Name = "example",
///         RecordingConfigurationArn = exampleRecordingConfiguration.Arn,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ivs"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/s3"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := s3.NewBucket(ctx, "example", &s3.BucketArgs{
/// 			BucketPrefix: pulumi.String("example-ivs-recordings-"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleRecordingConfiguration, err := ivs.NewRecordingConfiguration(ctx, "example", &ivs.RecordingConfigurationArgs{
/// 			DestinationConfiguration: &ivs.RecordingConfigurationDestinationConfigurationArgs{
/// 				S3: &ivs.RecordingConfigurationDestinationConfigurationS3Args{
/// 					BucketName: example.ID(),
/// 				},
/// 			},
/// 			Name: pulumi.String("example"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ivs.NewChannel(ctx, "example", &ivs.ChannelArgs{
/// 			Name:                      pulumi.String("example"),
/// 			RecordingConfigurationArn: exampleRecordingConfiguration.Arn,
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
/// resource "aws_s3_bucket" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   bucket_prefix = "example-ivs-recordings-"
/// }
/// resource "aws_ivs_recording_configuration" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   destination_configuration {
///     s3 {
///       bucket_name = aws_s3_bucket.example.id
///     }
///   }
///   name = "example"
/// }
/// resource "aws_ivs_channel" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                        = "example"
///   recording_configuration_arn = aws_ivs_recording_configuration.example.arn
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.s3.Bucket;
/// import com.pulumi.aws.s3.BucketArgs;
/// import com.pulumi.aws.ivs.RecordingConfiguration;
/// import com.pulumi.aws.ivs.RecordingConfigurationArgs;
/// import com.pulumi.aws.ivs.inputs.RecordingConfigurationDestinationConfigurationArgs;
/// import com.pulumi.aws.ivs.inputs.RecordingConfigurationDestinationConfigurationS3Args;
/// import com.pulumi.aws.ivs.Channel;
/// import com.pulumi.aws.ivs.ChannelArgs;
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
///         var example = new Bucket("example", BucketArgs.builder()
///             .bucketPrefix("example-ivs-recordings-")
///             .build());
///
///         var exampleRecordingConfiguration = new RecordingConfiguration("exampleRecordingConfiguration", RecordingConfigurationArgs.builder()
///             .destinationConfiguration(RecordingConfigurationDestinationConfigurationArgs.builder()
///                 .s3(RecordingConfigurationDestinationConfigurationS3Args.builder()
///                     .bucketName(example.id())
///                     .build())
///                 .build())
///             .name("example")
///             .build());
///
///         var exampleChannel = new Channel("exampleChannel", ChannelArgs.builder()
///             .name("example")
///             .recordingConfigurationArn(exampleRecordingConfiguration.arn())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:s3:Bucket
///     properties:
///       bucketPrefix: example-ivs-recordings-
///   exampleRecordingConfiguration:
///     type: aws:ivs:RecordingConfiguration
///     name: example
///     properties:
///       destinationConfiguration:
///         s3:
///           bucketName: ${example.id}
///       name: example
///   exampleChannel:
///     type: aws:ivs:Channel
///     name: example
///     properties:
///       name: example
///       recordingConfigurationArn: ${exampleRecordingConfiguration.arn}
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// - `arn` (String) ARN of the IVS channel.
///
///
/// Using `pulumi import`, import IVS (Interactive Video) Channel using the ARN. For example:
///
/// ```sh
/// $ pulumi import aws:ivs/channel:Channel example arn:aws:ivs:us-west-2:326937407773:channel/0Y1lcs4U7jk5
/// ```
class Channel extends pulumi.CustomResource {
  /// ARN of the Channel.
  late final pulumi.Output<String> arn;

  /// If `true`, channel is private (enabled for playback authorization).
  late final pulumi.Output<bool> authorized;

  /// Channel ingest endpoint, part of the definition of an ingest server, used when setting up streaming software.
  late final pulumi.Output<String> ingestEndpoint;

  /// Channel latency mode. Valid values: `NORMAL`, `LOW`.
  late final pulumi.Output<String> latencyMode;

  /// Channel name.
  late final pulumi.Output<String> name;

  /// Channel playback URL.
  late final pulumi.Output<String> playbackUrl;

  /// Recording configuration ARN.
  late final pulumi.Output<String> recordingConfigurationArn;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Channel type, which determines the allowable resolution and bitrate. Valid values: `STANDARD`, `BASIC`, `ADVANCED_SD`, `ADVANCED_HD`.
  late final pulumi.Output<String> type;

  /// Creates a new [Channel].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Channel]. {@macro pulumi_ivs_channel_channel_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Channel(
    String name, {
    ChannelArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ivs/channel:Channel',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    authorized = registerOutput<bool>('authorized');
    ingestEndpoint = registerOutput<String>('ingestEndpoint');
    latencyMode = registerOutput<String>('latencyMode');
    this.name = registerOutput<String>('name');
    playbackUrl = registerOutput<String>('playbackUrl');
    recordingConfigurationArn = registerOutput<String>(
      'recordingConfigurationArn',
    );
    region = registerOutput<String>('region');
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
    type = registerOutput<String>('type');
  }

  /// Gets an existing [Channel] resource's state with the given [name] and [id].
  static Channel get(
    String name,
    pulumi.Input<String> id, {
    ChannelState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Channel._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Channel._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ivs/channel:Channel',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    authorized = registerOutput<bool>('authorized');
    ingestEndpoint = registerOutput<String>('ingestEndpoint');
    latencyMode = registerOutput<String>('latencyMode');
    this.name = registerOutput<String>('name');
    playbackUrl = registerOutput<String>('playbackUrl');
    recordingConfigurationArn = registerOutput<String>(
      'recordingConfigurationArn',
    );
    region = registerOutput<String>('region');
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
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [Channel] resource.
  Channel.reference(String urn)
    : super(
        'aws:ivs/channel:Channel',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    authorized = registerOutput<bool>('authorized');
    ingestEndpoint = registerOutput<String>('ingestEndpoint');
    latencyMode = registerOutput<String>('latencyMode');
    name = registerOutput<String>('name');
    playbackUrl = registerOutput<String>('playbackUrl');
    recordingConfigurationArn = registerOutput<String>(
      'recordingConfigurationArn',
    );
    region = registerOutput<String>('region');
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
    type = registerOutput<String>('type');
  }
}

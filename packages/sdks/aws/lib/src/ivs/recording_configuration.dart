import 'package:pulumi/pulumi.dart' as pulumi;

import 'recording_configuration_args.dart';
import 'recording_configuration_destination_configuration.dart';
import 'recording_configuration_state.dart';
import 'recording_configuration_thumbnail_configuration.dart';

/// Resource for managing an AWS IVS (Interactive Video) Recording Configuration.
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
/// const example = new aws.ivs.RecordingConfiguration("example", {
///     destinationConfiguration: {
///         s3: {
///             bucketName: "ivs-stream-archive",
///         },
///     },
///     name: "recording_configuration-1",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ivs.RecordingConfiguration("example",
///     destination_configuration={
///         "s3": {
///             "bucket_name": "ivs-stream-archive",
///         },
///     },
///     name="recording_configuration-1")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Ivs.RecordingConfiguration("example", new()
///     {
///         DestinationConfiguration = new Aws.Ivs.Inputs.RecordingConfigurationDestinationConfigurationArgs
///         {
///             S3 = new Aws.Ivs.Inputs.RecordingConfigurationDestinationConfigurationS3Args
///             {
///                 BucketName = "ivs-stream-archive",
///             },
///         },
///         Name = "recording_configuration-1",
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
/// 		_, err := ivs.NewRecordingConfiguration(ctx, "example", &ivs.RecordingConfigurationArgs{
/// 			DestinationConfiguration: &ivs.RecordingConfigurationDestinationConfigurationArgs{
/// 				S3: &ivs.RecordingConfigurationDestinationConfigurationS3Args{
/// 					BucketName: pulumi.String("ivs-stream-archive"),
/// 				},
/// 			},
/// 			Name: pulumi.String("recording_configuration-1"),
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
/// resource "aws_ivs_recording_configuration" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   destination_configuration {
///     s3 {
///       bucket_name = "ivs-stream-archive"
///     }
///   }
///   name = "recording_configuration-1"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ivs.RecordingConfiguration;
/// import com.pulumi.aws.ivs.RecordingConfigurationArgs;
/// import com.pulumi.aws.ivs.inputs.RecordingConfigurationDestinationConfigurationArgs;
/// import com.pulumi.aws.ivs.inputs.RecordingConfigurationDestinationConfigurationS3Args;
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
///         var example = new RecordingConfiguration("example", RecordingConfigurationArgs.builder()
///             .destinationConfiguration(RecordingConfigurationDestinationConfigurationArgs.builder()
///                 .s3(RecordingConfigurationDestinationConfigurationS3Args.builder()
///                     .bucketName("ivs-stream-archive")
///                     .build())
///                 .build())
///             .name("recording_configuration-1")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ivs:RecordingConfiguration
///     properties:
///       destinationConfiguration:
///         s3:
///           bucketName: ivs-stream-archive
///       name: recording_configuration-1
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// - `arn` (String) ARN of the IVS recording configuration.
///
///
/// Using `pulumi import`, import IVS (Interactive Video) Recording Configuration using the ARN. For example:
///
/// ```sh
/// $ pulumi import aws:ivs/recordingConfiguration:RecordingConfiguration example arn:aws:ivs:us-west-2:326937407773:recording-configuration/KAk1sHBl2L47
/// ```
class RecordingConfiguration extends pulumi.CustomResource {
  /// ARN of the Recording Configuration.
  late final pulumi.Output<String> arn;

  /// Object containing destination configuration for where recorded video will be stored.
  late final pulumi.Output<RecordingConfigurationDestinationConfiguration>
  destinationConfiguration;

  /// Recording Configuration name.
  late final pulumi.Output<String> name;

  /// If a broadcast disconnects and then reconnects within the specified interval, the multiple streams will be considered a single broadcast and merged together.
  late final pulumi.Output<int> recordingReconnectWindowSeconds;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// The current state of the Recording Configuration.
  late final pulumi.Output<String> state;

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Object containing information to enable/disable the recording of thumbnails for a live session and modify the interval at which thumbnails are generated for the live session.
  late final pulumi.Output<RecordingConfigurationThumbnailConfiguration>
  thumbnailConfiguration;

  /// Creates a new [RecordingConfiguration].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RecordingConfiguration]. {@macro pulumi_ivs_recording_configuration_recording_configuration_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RecordingConfiguration(
    String name, {
    RecordingConfigurationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ivs/recordingConfiguration:RecordingConfiguration',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    destinationConfiguration =
        registerOutput<RecordingConfigurationDestinationConfiguration>(
          'destinationConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            RecordingConfigurationDestinationConfiguration.fromMap,
          ),
        );
    this.name = registerOutput<String>('name');
    recordingReconnectWindowSeconds = registerOutput<int>(
      'recordingReconnectWindowSeconds',
    );
    region = registerOutput<String>('region');
    state = registerOutput<String>('state');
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
    thumbnailConfiguration =
        registerOutput<RecordingConfigurationThumbnailConfiguration>(
          'thumbnailConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            RecordingConfigurationThumbnailConfiguration.fromMap,
          ),
        );
  }

  /// Gets an existing [RecordingConfiguration] resource's state with the given [name] and [id].
  static RecordingConfiguration get(
    String name,
    pulumi.Input<String> id, {
    RecordingConfigurationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return RecordingConfiguration._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  RecordingConfiguration._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ivs/recordingConfiguration:RecordingConfiguration',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    destinationConfiguration =
        registerOutput<RecordingConfigurationDestinationConfiguration>(
          'destinationConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            RecordingConfigurationDestinationConfiguration.fromMap,
          ),
        );
    this.name = registerOutput<String>('name');
    recordingReconnectWindowSeconds = registerOutput<int>(
      'recordingReconnectWindowSeconds',
    );
    region = registerOutput<String>('region');
    this.state = registerOutput<String>('state');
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
    thumbnailConfiguration =
        registerOutput<RecordingConfigurationThumbnailConfiguration>(
          'thumbnailConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            RecordingConfigurationThumbnailConfiguration.fromMap,
          ),
        );
  }

  /// Creates a typed reference to an existing [RecordingConfiguration] resource.
  RecordingConfiguration.reference(String urn)
    : super(
        'aws:ivs/recordingConfiguration:RecordingConfiguration',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    destinationConfiguration =
        registerOutput<RecordingConfigurationDestinationConfiguration>(
          'destinationConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            RecordingConfigurationDestinationConfiguration.fromMap,
          ),
        );
    name = registerOutput<String>('name');
    recordingReconnectWindowSeconds = registerOutput<int>(
      'recordingReconnectWindowSeconds',
    );
    region = registerOutput<String>('region');
    state = registerOutput<String>('state');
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
    thumbnailConfiguration =
        registerOutput<RecordingConfigurationThumbnailConfiguration>(
          'thumbnailConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            RecordingConfigurationThumbnailConfiguration.fromMap,
          ),
        );
  }
}

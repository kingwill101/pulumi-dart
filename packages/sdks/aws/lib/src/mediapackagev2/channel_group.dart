import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_group_args.dart';
import 'channel_group_state.dart';

/// Creates an AWS Elemental MediaPackage Version 2 Channel Group.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.mediapackagev2.ChannelGroup("example", {
///     name: "example",
///     description: "channel group for example channels",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.mediapackagev2.ChannelGroup("example",
///     name="example",
///     description="channel group for example channels")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.MediaPackageV2.ChannelGroup("example", new()
///     {
///         Name = "example",
///         Description = "channel group for example channels",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/mediapackagev2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := mediapackagev2.NewChannelGroup(ctx, "example", &mediapackagev2.ChannelGroupArgs{
/// 			Name:        pulumi.String("example"),
/// 			Description: pulumi.String("channel group for example channels"),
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
/// resource "aws_mediapackagev2_channel_group" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name        = "example"
///   description = "channel group for example channels"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.mediapackagev2.ChannelGroup;
/// import com.pulumi.aws.mediapackagev2.ChannelGroupArgs;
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
///         var example = new ChannelGroup("example", ChannelGroupArgs.builder()
///             .name("example")
///             .description("channel group for example channels")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:mediapackagev2:ChannelGroup
///     properties:
///       name: example
///       description: channel group for example channels
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import Elemental MediaPackage Version 2 Channel Group using the channel group's `name`. For example:
///
/// ```sh
/// $ pulumi import aws:mediapackagev2/channelGroup:ChannelGroup example example
/// ```
class ChannelGroup extends pulumi.CustomResource {
  /// ARN of the channel group
  late final pulumi.Output<String> arn;

  /// Description of the channel group
  late final pulumi.Output<String?> description;

  /// Egress domain of the channel group
  late final pulumi.Output<String> egressDomain;

  /// Unique identifier naming the channel group
  late final pulumi.Output<String> name;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [ChannelGroup].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ChannelGroup]. {@macro pulumi_mediapackagev2_channel_group_channel_group_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ChannelGroup(
    String name, {
    ChannelGroupArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:mediapackagev2/channelGroup:ChannelGroup',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    egressDomain = registerOutput<String>('egressDomain');
    this.name = registerOutput<String>('name');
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
  }

  /// Gets an existing [ChannelGroup] resource's state with the given [name] and [id].
  static ChannelGroup get(
    String name,
    pulumi.Input<String> id, {
    ChannelGroupState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ChannelGroup._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ChannelGroup._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:mediapackagev2/channelGroup:ChannelGroup',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    egressDomain = registerOutput<String>('egressDomain');
    this.name = registerOutput<String>('name');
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
  }

  /// Creates a typed reference to an existing [ChannelGroup] resource.
  ChannelGroup.reference(String urn)
    : super(
        'aws:mediapackagev2/channelGroup:ChannelGroup',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    description = registerOutput<String?>('description');
    egressDomain = registerOutput<String>('egressDomain');
    name = registerOutput<String>('name');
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
  }
}

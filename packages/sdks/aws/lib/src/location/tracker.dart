import 'package:pulumi/pulumi.dart' as pulumi;

import 'tracker_args.dart';
import 'tracker_state.dart';

/// Provides a Location Service Tracker.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.location.Tracker("example", {trackerName: "example"});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.location.Tracker("example", tracker_name="example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Location.Tracker("example", new()
///     {
///         TrackerName = "example",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/location"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := location.NewTracker(ctx, "example", &location.TrackerArgs{
/// 			TrackerName: pulumi.String("example"),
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
/// resource "aws_location_tracker" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   tracker_name = "example"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.location.Tracker;
/// import com.pulumi.aws.location.TrackerArgs;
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
///         var example = new Tracker("example", TrackerArgs.builder()
///             .trackerName("example")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:location:Tracker
///     properties:
///       trackerName: example
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import `aws.location.Tracker` resources using the tracker name. For example:
///
/// ```sh
/// $ pulumi import aws:location/tracker:Tracker example example
/// ```
class Tracker extends pulumi.CustomResource {
  /// The timestamp for when the tracker resource was created in ISO 8601 format.
  late final pulumi.Output<String> createTime;

  /// The optional description for the tracker resource.
  late final pulumi.Output<String?> description;

  /// A key identifier for an AWS KMS customer managed key assigned to the Amazon Location resource.
  late final pulumi.Output<String?> kmsKeyId;

  /// The position filtering method of the tracker resource. Valid values: `TimeBased`, `DistanceBased`, `AccuracyBased`. Default: `TimeBased`.
  late final pulumi.Output<String?> positionFiltering;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Key-value tags for the tracker. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// ARN for the tracker resource. Used when you need to specify a resource across all AWS.
  late final pulumi.Output<String> trackerArn;

  /// The name of the tracker resource.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> trackerName;

  /// The timestamp for when the tracker resource was last updated in ISO 8601 format.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [Tracker].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Tracker]. {@macro pulumi_location_tracker_tracker_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Tracker(
    String name, {
    TrackerArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:location/tracker:Tracker',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String?>('description');
    kmsKeyId = registerOutput<String?>('kmsKeyId');
    positionFiltering = registerOutput<String?>('positionFiltering');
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
    trackerArn = registerOutput<String>('trackerArn');
    trackerName = registerOutput<String>('trackerName');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Gets an existing [Tracker] resource's state with the given [name] and [id].
  static Tracker get(
    String name,
    pulumi.Input<String> id, {
    TrackerState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Tracker._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Tracker._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:location/tracker:Tracker',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String?>('description');
    kmsKeyId = registerOutput<String?>('kmsKeyId');
    positionFiltering = registerOutput<String?>('positionFiltering');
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
    trackerArn = registerOutput<String>('trackerArn');
    trackerName = registerOutput<String>('trackerName');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [Tracker] resource.
  Tracker.reference(String urn)
    : super(
        'aws:location/tracker:Tracker',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String?>('description');
    kmsKeyId = registerOutput<String?>('kmsKeyId');
    positionFiltering = registerOutput<String?>('positionFiltering');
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
    trackerArn = registerOutput<String>('trackerArn');
    trackerName = registerOutput<String>('trackerName');
    updateTime = registerOutput<String>('updateTime');
  }
}

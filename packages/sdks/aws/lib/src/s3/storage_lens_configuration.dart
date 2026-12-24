import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_lens_configuration_args.dart';
import 'storage_lens_configuration_state.dart';
import 'storage_lens_configuration_storage_lens_configuration.dart';

/// Provides a resource to manage an S3 Storage Lens configuration.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const current = aws.getCallerIdentity({});
/// const example = new aws.s3control.StorageLensConfiguration("example", {
///     storageLensConfiguration: {
///         accountLevel: {
///             activityMetrics: {
///                 enabled: true,
///             },
///             bucketLevel: {
///                 activityMetrics: {
///                     enabled: true,
///                 },
///             },
///         },
///         dataExport: {
///             cloudWatchMetrics: {
///                 enabled: true,
///             },
///             s3BucketDestination: {
///                 encryption: {
///                     sseS3s: [{}],
///                 },
///                 accountId: current.then(current => current.accountId),
///                 arn: target.arn,
///                 format: "CSV",
///                 outputSchemaVersion: "V_1",
///             },
///         },
///         exclude: {
///             buckets: [
///                 b1.arn,
///                 b2.arn,
///             ],
///             regions: ["us-east-2"],
///         },
///         enabled: true,
///     },
///     configId: "example-1",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// current = aws.get_caller_identity()
/// example = aws.s3control.StorageLensConfiguration("example",
///     storage_lens_configuration={
///         "account_level": {
///             "activity_metrics": {
///                 "enabled": True,
///             },
///             "bucket_level": {
///                 "activity_metrics": {
///                     "enabled": True,
///                 },
///             },
///         },
///         "data_export": {
///             "cloud_watch_metrics": {
///                 "enabled": True,
///             },
///             "s3_bucket_destination": {
///                 "encryption": {
///                     "sse_s3s": [{}],
///                 },
///                 "account_id": current.account_id,
///                 "arn": target["arn"],
///                 "format": "CSV",
///                 "output_schema_version": "V_1",
///             },
///         },
///         "exclude": {
///             "buckets": [
///                 b1["arn"],
///                 b2["arn"],
///             ],
///             "regions": ["us-east-2"],
///         },
///         "enabled": True,
///     },
///     config_id="example-1")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var current = Aws.GetCallerIdentity.Invoke();
///
///     var example = new Aws.S3Control.StorageLensConfiguration("example", new()
///     {
///         StorageLensConfigurationDetail = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationArgs
///         {
///             AccountLevel = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationAccountLevelArgs
///             {
///                 ActivityMetrics = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationAccountLevelActivityMetricsArgs
///                 {
///                     Enabled = true,
///                 },
///                 BucketLevel = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelArgs
///                 {
///                     ActivityMetrics = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelActivityMetricsArgs
///                     {
///                         Enabled = true,
///                     },
///                 },
///             },
///             DataExport = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationDataExportArgs
///             {
///                 CloudWatchMetrics = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationDataExportCloudWatchMetricsArgs
///                 {
///                     Enabled = true,
///                 },
///                 S3BucketDestination = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationArgs
///                 {
///                     Encryption = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationEncryptionArgs
///                     {
///                         SseS3s = new[]
///                         {
///                             null,
///                         },
///                     },
///                     AccountId = current.Apply(getCallerIdentityResult => getCallerIdentityResult.AccountId),
///                     Arn = target.Arn,
///                     Format = "CSV",
///                     OutputSchemaVersion = "V_1",
///                 },
///             },
///             Exclude = new Aws.S3Control.Inputs.StorageLensConfigurationStorageLensConfigurationExcludeArgs
///             {
///                 Buckets = new[]
///                 {
///                     b1.Arn,
///                     b2.Arn,
///                 },
///                 Regions = new[]
///                 {
///                     "us-east-2",
///                 },
///             },
///             Enabled = true,
///         },
///         ConfigId = "example-1",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/s3control"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		current, err := aws.GetCallerIdentity(ctx, &aws.GetCallerIdentityArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = s3control.NewStorageLensConfiguration(ctx, "example", &s3control.StorageLensConfigurationArgs{
/// 			StorageLensConfiguration: &s3control.StorageLensConfigurationStorageLensConfigurationArgs{
/// 				AccountLevel: &s3control.StorageLensConfigurationStorageLensConfigurationAccountLevelArgs{
/// 					ActivityMetrics: &s3control.StorageLensConfigurationStorageLensConfigurationAccountLevelActivityMetricsArgs{
/// 						Enabled: pulumi.Bool(true),
/// 					},
/// 					BucketLevel: &s3control.StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelArgs{
/// 						ActivityMetrics: &s3control.StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelActivityMetricsArgs{
/// 							Enabled: pulumi.Bool(true),
/// 						},
/// 					},
/// 				},
/// 				DataExport: &s3control.StorageLensConfigurationStorageLensConfigurationDataExportArgs{
/// 					CloudWatchMetrics: &s3control.StorageLensConfigurationStorageLensConfigurationDataExportCloudWatchMetricsArgs{
/// 						Enabled: pulumi.Bool(true),
/// 					},
/// 					S3BucketDestination: &s3control.StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationArgs{
/// 						Encryption: &s3control.StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationEncryptionArgs{
/// 							SseS3s: s3control.StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationEncryptionSseS3Array{
/// 								&s3control.StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationEncryptionSseS3Args{},
/// 							},
/// 						},
/// 						AccountId:           pulumi.String(current.AccountId),
/// 						Arn:                 pulumi.Any(target.Arn),
/// 						Format:              pulumi.String("CSV"),
/// 						OutputSchemaVersion: pulumi.String("V_1"),
/// 					},
/// 				},
/// 				Exclude: &s3control.StorageLensConfigurationStorageLensConfigurationExcludeArgs{
/// 					Buckets: pulumi.StringArray{
/// 						b1.Arn,
/// 						b2.Arn,
/// 					},
/// 					Regions: pulumi.StringArray{
/// 						pulumi.String("us-east-2"),
/// 					},
/// 				},
/// 				Enabled: pulumi.Bool(true),
/// 			},
/// 			ConfigId: pulumi.String("example-1"),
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
/// data "aws_caller_identity" "current" {
/// }
///
/// resource "aws_s3control_storage_lens_configuration" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   storage_lens_configuration {
///     account_level {
///       activity_metrics {
///         enabled = true
///       }
///       bucket_level {
///         activity_metrics {
///           enabled = true
///         }
///       }
///     }
///     data_export {
///       cloud_watch_metrics {
///         enabled = true
///       }
///       s3_bucket_destination {
///         encryption {
///           sse_s3 {
///           }
///         }
///         account_id            = data.aws_caller_identity.current.account_id
///         arn                   = target.arn
///         format                = "CSV"
///         output_schema_version = "V_1"
///       }
///     }
///     exclude {
///       buckets = [b1.arn, b2.arn]
///       regions = ["us-east-2"]
///     }
///     enabled = true
///   }
///   config_id = "example-1"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.AwsFunctions;
/// import com.pulumi.aws.inputs.GetCallerIdentityArgs;
/// import com.pulumi.aws.s3control.StorageLensConfiguration;
/// import com.pulumi.aws.s3control.StorageLensConfigurationArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationAccountLevelArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationAccountLevelActivityMetricsArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelActivityMetricsArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationDataExportArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationDataExportCloudWatchMetricsArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationEncryptionArgs;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationEncryptionSseS3Args;
/// import com.pulumi.aws.s3control.inputs.StorageLensConfigurationStorageLensConfigurationExcludeArgs;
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
///         final var current = AwsFunctions.getCallerIdentity(GetCallerIdentityArgs.builder()
///             .build());
///
///         var example = new StorageLensConfiguration("example", StorageLensConfigurationArgs.builder()
///             .storageLensConfiguration(StorageLensConfigurationStorageLensConfigurationArgs.builder()
///                 .accountLevel(StorageLensConfigurationStorageLensConfigurationAccountLevelArgs.builder()
///                     .activityMetrics(StorageLensConfigurationStorageLensConfigurationAccountLevelActivityMetricsArgs.builder()
///                         .enabled(true)
///                         .build())
///                     .bucketLevel(StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelArgs.builder()
///                         .activityMetrics(StorageLensConfigurationStorageLensConfigurationAccountLevelBucketLevelActivityMetricsArgs.builder()
///                             .enabled(true)
///                             .build())
///                         .build())
///                     .build())
///                 .dataExport(StorageLensConfigurationStorageLensConfigurationDataExportArgs.builder()
///                     .cloudWatchMetrics(StorageLensConfigurationStorageLensConfigurationDataExportCloudWatchMetricsArgs.builder()
///                         .enabled(true)
///                         .build())
///                     .s3BucketDestination(StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationArgs.builder()
///                         .encryption(StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationEncryptionArgs.builder()
///                             .sseS3s(StorageLensConfigurationStorageLensConfigurationDataExportS3BucketDestinationEncryptionSseS3Args.builder()
///                                 .build())
///                             .build())
///                         .accountId(current.accountId())
///                         .arn(target.get("arn"))
///                         .format("CSV")
///                         .outputSchemaVersion("V_1")
///                         .build())
///                     .build())
///                 .exclude(StorageLensConfigurationStorageLensConfigurationExcludeArgs.builder()
///                     .buckets(
///                         b1.get("arn"),
///                         b2.get("arn"))
///                     .regions("us-east-2")
///                     .build())
///                 .enabled(true)
///                 .build())
///             .configId("example-1")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:s3control:StorageLensConfiguration
///     properties:
///       storageLensConfiguration:
///         accountLevel:
///           activityMetrics:
///             enabled: true
///           bucketLevel:
///             activityMetrics:
///               enabled: true
///         dataExport:
///           cloudWatchMetrics:
///             enabled: true
///           s3BucketDestination:
///             encryption:
///               sseS3s:
///                 - {}
///             accountId: ${current.accountId}
///             arn: ${target.arn}
///             format: CSV
///             outputSchemaVersion: V_1
///         exclude:
///           buckets:
///             - ${b1.arn}
///             - ${b2.arn}
///           regions:
///             - us-east-2
///         enabled: true
///       configId: example-1
/// variables:
///   current:
///     fn::invoke:
///       function: aws:getCallerIdentity
///       arguments: {}
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import S3 Storage Lens configurations using the `accountId` and `configId`, separated by a colon (`:`). For example:
///
/// ```sh
/// $ pulumi import aws:s3control/storageLensConfiguration:StorageLensConfiguration example 123456789012:example-1
/// ```
class StorageLensConfiguration extends pulumi.CustomResource {
  /// AWS account ID for the S3 Storage Lens configuration. Defaults to automatically determined account ID of the AWS provider.
  late final pulumi.Output<String> accountId;

  /// ARN of the S3 Storage Lens configuration.
  late final pulumi.Output<String> arn;

  /// ID of the S3 Storage Lens configuration.
  late final pulumi.Output<String> configId;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// S3 Storage Lens configuration. See `storageLensConfiguration` below for more details.
  late final pulumi.Output<StorageLensConfigurationStorageLensConfiguration>
  storageLensConfiguration;

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Creates a new [StorageLensConfiguration].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [StorageLensConfiguration]. {@macro pulumi_s3_control_storage_lens_configuration_storage_lens_configuration_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  StorageLensConfiguration(
    String name, {
    StorageLensConfigurationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:s3control/storageLensConfiguration:StorageLensConfiguration',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    accountId = registerOutput<String>('accountId');
    arn = registerOutput<String>('arn');
    configId = registerOutput<String>('configId');
    region = registerOutput<String>('region');
    storageLensConfiguration =
        registerOutput<StorageLensConfigurationStorageLensConfiguration>(
          'storageLensConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            StorageLensConfigurationStorageLensConfiguration.fromMap,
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
  }

  /// Gets an existing [StorageLensConfiguration] resource's state with the given [name] and [id].
  static StorageLensConfiguration get(
    String name,
    pulumi.Input<String> id, {
    StorageLensConfigurationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return StorageLensConfiguration._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  StorageLensConfiguration._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:s3control/storageLensConfiguration:StorageLensConfiguration',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    accountId = registerOutput<String>('accountId');
    arn = registerOutput<String>('arn');
    configId = registerOutput<String>('configId');
    region = registerOutput<String>('region');
    storageLensConfiguration =
        registerOutput<StorageLensConfigurationStorageLensConfiguration>(
          'storageLensConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            StorageLensConfigurationStorageLensConfiguration.fromMap,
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
  }

  /// Creates a typed reference to an existing [StorageLensConfiguration] resource.
  StorageLensConfiguration.reference(String urn)
    : super(
        'aws:s3control/storageLensConfiguration:StorageLensConfiguration',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    accountId = registerOutput<String>('accountId');
    arn = registerOutput<String>('arn');
    configId = registerOutput<String>('configId');
    region = registerOutput<String>('region');
    storageLensConfiguration =
        registerOutput<StorageLensConfigurationStorageLensConfiguration>(
          'storageLensConfiguration',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            StorageLensConfigurationStorageLensConfiguration.fromMap,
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
  }
}

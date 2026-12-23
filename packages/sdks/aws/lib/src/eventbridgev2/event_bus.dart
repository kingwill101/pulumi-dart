import 'package:pulumi/pulumi.dart' as pulumi;
import 'event_bus_args.dart';
import 'event_bus_encryption_configuration.dart';
import 'event_bus_state.dart';
import 'event_bus_storage_configuration.dart';
import 'event_bus_timeouts.dart';

/// Manages an Amazon EventBridge V2 event bus. An event bus receives events and delivers them to subscribers, and can optionally store events for replay.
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
/// const example = new aws.eventbridgev2.EventBus("example", {name: "example"});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.eventbridgev2.EventBus("example", name="example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.EventBridgeV2.EventBus("example", new()
///     {
///         Name = "example",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/eventbridgev2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := eventbridgev2.NewEventBus(ctx, "example", &eventbridgev2.EventBusArgs{
/// 			Name: pulumi.String("example"),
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
/// resource "aws_eventbridgev2_event_bus" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name = "example"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.eventbridgev2.EventBus;
/// import com.pulumi.aws.eventbridgev2.EventBusArgs;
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
///         var example = new EventBus("example", EventBusArgs.builder()
///             .name("example")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:eventbridgev2:EventBus
///     properties:
///       name: example
/// ```
///
///
/// ### With Encryption and Storage Configuration
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const current = aws.getCallerIdentity({});
/// const currentGetPartition = aws.getPartition({});
/// const currentGetRegion = aws.getRegion({});
/// const example = new aws.kms.Key("example", {
///     description: "example",
///     deletionWindowInDays: 7,
///     enableKeyRotation: true,
///     policy: JSON.stringify({
///         Version: "2012-10-17",
///         Statement: [
///             {
///                 Sid: "EnableRootAccess",
///                 Effect: "Allow",
///                 Principal: {
///                     AWS: Promise.all([currentGetPartition, current]).then(([currentGetPartition, current]) => `arn:${currentGetPartition.partition}:iam::${current.accountId}:root`),
///                 },
///                 Action: "kms:*",
///                 Resource: "*",
///             },
///             {
///                 Sid: "AllowEventBridgeServicePrincipal",
///                 Effect: "Allow",
///                 Principal: {
///                     Service: "events.amazonaws.com",
///                 },
///                 Action: [
///                     "kms:Decrypt",
///                     "kms:Encrypt",
///                     "kms:GenerateDataKeyWithoutPlaintext",
///                     "kms:ReEncryptFrom",
///                     "kms:ReEncryptTo",
///                 ],
///                 Resource: "*",
///                 Condition: {
///                     StringEquals: {
///                         "aws:SourceAccount": current.then(current => current.accountId),
///                     },
///                     StringLike: {
///                         "kms:EncryptionContext:aws:events:event-busv2:arn": Promise.all([currentGetPartition, currentGetRegion, current]).then(([currentGetPartition, currentGetRegion, current]) => `arn:${currentGetPartition.partition}:events:${currentGetRegion.region}:${current.accountId}:event-busv2/example/*`),
///                     },
///                 },
///             },
///         ],
///     }),
/// });
/// const exampleEventBus = new aws.eventbridgev2.EventBus("example", {
///     name: "example",
///     description: "Example event bus",
///     encryptionConfiguration: {
///         kmsKeyIdentifier: example.arn,
///     },
///     storageConfiguration: {
///         retentionPeriodInDays: 1,
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import json
/// import pulumi_aws as aws
///
/// current = aws.get_caller_identity()
/// current_get_partition = aws.get_partition()
/// current_get_region = aws.get_region()
/// example = aws.kms.Key("example",
///     description="example",
///     deletion_window_in_days=7,
///     enable_key_rotation=True,
///     policy=json.dumps({
///         "Version": "2012-10-17",
///         "Statement": [
///             {
///                 "Sid": "EnableRootAccess",
///                 "Effect": "Allow",
///                 "Principal": {
///                     "AWS": f"arn:{current_get_partition.partition}:iam::{current.account_id}:root",
///                 },
///                 "Action": "kms:*",
///                 "Resource": "*",
///             },
///             {
///                 "Sid": "AllowEventBridgeServicePrincipal",
///                 "Effect": "Allow",
///                 "Principal": {
///                     "Service": "events.amazonaws.com",
///                 },
///                 "Action": [
///                     "kms:Decrypt",
///                     "kms:Encrypt",
///                     "kms:GenerateDataKeyWithoutPlaintext",
///                     "kms:ReEncryptFrom",
///                     "kms:ReEncryptTo",
///                 ],
///                 "Resource": "*",
///                 "Condition": {
///                     "StringEquals": {
///                         "aws:SourceAccount": current.account_id,
///                     },
///                     "StringLike": {
///                         "kms:EncryptionContext:aws:events:event-busv2:arn": f"arn:{current_get_partition.partition}:events:{current_get_region.region}:{current.account_id}:event-busv2/example/*",
///                     },
///                 },
///             },
///         ],
///     }))
/// example_event_bus = aws.eventbridgev2.EventBus("example",
///     name="example",
///     description="Example event bus",
///     encryption_configuration={
///         "kms_key_identifier": example.arn,
///     },
///     storage_configuration={
///         "retention_period_in_days": 1,
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using System.Text.Json;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var current = Aws.GetCallerIdentity.Invoke();
///
///     var currentGetPartition = Aws.GetPartition.Invoke();
///
///     var currentGetRegion = Aws.GetRegion.Invoke();
///
///     var example = new Aws.Kms.Key("example", new()
///     {
///         Description = "example",
///         DeletionWindowInDays = 7,
///         EnableKeyRotation = true,
///         Policy = JsonSerializer.Serialize(new Dictionary<string, object?>
///         {
///             ["Version"] = "2012-10-17",
///             ["Statement"] = new[]
///             {
///                 new Dictionary<string, object?>
///                 {
///                     ["Sid"] = "EnableRootAccess",
///                     ["Effect"] = "Allow",
///                     ["Principal"] = new Dictionary<string, object?>
///                     {
///                         ["AWS"] = Output.Tuple(currentGetPartition, current).Apply(values =>
///                         {
///                             var currentGetPartition = values.Item1;
///                             var current = values.Item2;
///                             return $"arn:{currentGetPartition.Apply(getPartitionResult => getPartitionResult.Partition)}:iam::{current.Apply(getCallerIdentityResult => getCallerIdentityResult.AccountId)}:root";
///                         }),
///                     },
///                     ["Action"] = "kms:*",
///                     ["Resource"] = "*",
///                 },
///                 new Dictionary<string, object?>
///                 {
///                     ["Sid"] = "AllowEventBridgeServicePrincipal",
///                     ["Effect"] = "Allow",
///                     ["Principal"] = new Dictionary<string, object?>
///                     {
///                         ["Service"] = "events.amazonaws.com",
///                     },
///                     ["Action"] = new[]
///                     {
///                         "kms:Decrypt",
///                         "kms:Encrypt",
///                         "kms:GenerateDataKeyWithoutPlaintext",
///                         "kms:ReEncryptFrom",
///                         "kms:ReEncryptTo",
///                     },
///                     ["Resource"] = "*",
///                     ["Condition"] = new Dictionary<string, object?>
///                     {
///                         ["StringEquals"] = new Dictionary<string, object?>
///                         {
///                             ["aws:SourceAccount"] = current.Apply(getCallerIdentityResult => getCallerIdentityResult.AccountId),
///                         },
///                         ["StringLike"] = new Dictionary<string, object?>
///                         {
///                             ["kms:EncryptionContext:aws:events:event-busv2:arn"] = Output.Tuple(currentGetPartition, currentGetRegion, current).Apply(values =>
///                             {
///                                 var currentGetPartition = values.Item1;
///                                 var currentGetRegion = values.Item2;
///                                 var current = values.Item3;
///                                 return $"arn:{currentGetPartition.Apply(getPartitionResult => getPartitionResult.Partition)}:events:{currentGetRegion.Apply(getRegionResult => getRegionResult.Region)}:{current.Apply(getCallerIdentityResult => getCallerIdentityResult.AccountId)}:event-busv2/example/*";
///                             }),
///                         },
///                     },
///                 },
///             },
///         }),
///     });
///
///     var exampleEventBus = new Aws.EventBridgeV2.EventBus("example", new()
///     {
///         Name = "example",
///         Description = "Example event bus",
///         EncryptionConfiguration = new Aws.EventBridgeV2.Inputs.EventBusEncryptionConfigurationArgs
///         {
///             KmsKeyIdentifier = example.Arn,
///         },
///         StorageConfiguration = new Aws.EventBridgeV2.Inputs.EventBusStorageConfigurationArgs
///         {
///             RetentionPeriodInDays = 1,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"encoding/json"
/// 	"fmt"
///
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/eventbridgev2"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/kms"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		current, err := aws.GetCallerIdentity(ctx, &aws.GetCallerIdentityArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		currentGetPartition, err := aws.GetPartition(ctx, &aws.GetPartitionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		currentGetRegion, err := aws.GetRegion(ctx, &aws.GetRegionArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		tmpJSON0, err := json.Marshal(map[string]interface{}{
/// 			"Version": "2012-10-17",
/// 			"Statement": []interface{}{
/// 				map[string]interface{}{
/// 					"Sid":    "EnableRootAccess",
/// 					"Effect": "Allow",
/// 					"Principal": map[string]string{
/// 						"AWS": fmt.Sprintf("arn:%v:iam::%v:root", currentGetPartition.Partition, current.AccountId),
/// 					},
/// 					"Action":   "kms:*",
/// 					"Resource": "*",
/// 				},
/// 				map[string]interface{}{
/// 					"Sid":    "AllowEventBridgeServicePrincipal",
/// 					"Effect": "Allow",
/// 					"Principal": map[string]string{
/// 						"Service": "events.amazonaws.com",
/// 					},
/// 					"Action": []string{
/// 						"kms:Decrypt",
/// 						"kms:Encrypt",
/// 						"kms:GenerateDataKeyWithoutPlaintext",
/// 						"kms:ReEncryptFrom",
/// 						"kms:ReEncryptTo",
/// 					},
/// 					"Resource": "*",
/// 					"Condition": map[string]interface{}{
/// 						"StringEquals": map[string]interface{}{
/// 							"aws:SourceAccount": current.AccountId,
/// 						},
/// 						"StringLike": map[string]string{
/// 							"kms:EncryptionContext:aws:events:event-busv2:arn": fmt.Sprintf("arn:%v:events:%v:%v:event-busv2/example/*", currentGetPartition.Partition, currentGetRegion.Region, current.AccountId),
/// 						},
/// 					},
/// 				},
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		json0 := string(tmpJSON0)
/// 		example, err := kms.NewKey(ctx, "example", &kms.KeyArgs{
/// 			Description:          pulumi.String("example"),
/// 			DeletionWindowInDays: pulumi.Int(7),
/// 			EnableKeyRotation:    pulumi.Bool(true),
/// 			Policy:               json0,
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = eventbridgev2.NewEventBus(ctx, "example", &eventbridgev2.EventBusArgs{
/// 			Name:        pulumi.String("example"),
/// 			Description: pulumi.String("Example event bus"),
/// 			EncryptionConfiguration: &eventbridgev2.EventBusEncryptionConfigurationArgs{
/// 				KmsKeyIdentifier: example.Arn,
/// 			},
/// 			StorageConfiguration: &eventbridgev2.EventBusStorageConfigurationArgs{
/// 				RetentionPeriodInDays: pulumi.Int(1),
/// 			},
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
/// data "aws_partition" "currentGetPartition" {
/// }
/// data "aws_region" "currentGetRegion" {
/// }
///
/// resource "aws_kms_key" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   description             = "example"
///   deletion_window_in_days = 7
///   enable_key_rotation     = true
///   policy = jsonencode({
///     "Version" = "2012-10-17"
///     "Statement" = [{
///       "Sid"    = "EnableRootAccess"
///       "Effect" = "Allow"
///       "Principal" = {
///         "AWS" ="arn:${data.aws_partition.currentGetPartition.partition}:iam::${data.aws_caller_identity.current.account_id}:root"
///       }
///       "Action"   = "kms:*"
///       "Resource" = "*"
///       }, {
///       "Sid"    = "AllowEventBridgeServicePrincipal"
///       "Effect" = "Allow"
///       "Principal" = {
///         "Service" = "events.amazonaws.com"
///       }
///       "Action"   = ["kms:Decrypt", "kms:Encrypt", "kms:GenerateDataKeyWithoutPlaintext", "kms:ReEncryptFrom", "kms:ReEncryptTo"]
///       "Resource" = "*"
///       "Condition" = {
///         "StringEquals" = {
///           "aws:SourceAccount" = data.aws_caller_identity.current.account_id
///         }
///         "StringLike" = {
///           "kms:EncryptionContext:aws:events:event-busv2:arn" ="arn:${data.aws_partition.currentGetPartition.partition}:events:${data.aws_region.currentGetRegion.region}:${data.aws_caller_identity.current.account_id}:event-busv2/example/*"
///         }
///       }
///     }]
///   })
/// }
/// resource "aws_eventbridgev2_event_bus" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name        = "example"
///   description = "Example event bus"
///   encryption_configuration = {
///     kms_key_identifier = aws_kms_key.example.arn
///   }
///   storage_configuration = {
///     retention_period_in_days = 1
///   }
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
/// import com.pulumi.aws.inputs.GetPartitionArgs;
/// import com.pulumi.aws.inputs.GetRegionArgs;
/// import com.pulumi.aws.kms.Key;
/// import com.pulumi.aws.kms.KeyArgs;
/// import com.pulumi.aws.eventbridgev2.EventBus;
/// import com.pulumi.aws.eventbridgev2.EventBusArgs;
/// import com.pulumi.aws.eventbridgev2.inputs.EventBusEncryptionConfigurationArgs;
/// import com.pulumi.aws.eventbridgev2.inputs.EventBusStorageConfigurationArgs;
/// import static com.pulumi.codegen.internal.Serialization.*;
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
///         final var currentGetPartition = AwsFunctions.getPartition(GetPartitionArgs.builder()
///             .build());
///
///         final var currentGetRegion = AwsFunctions.getRegion(GetRegionArgs.builder()
///             .build());
///
///         var example = new Key("example", KeyArgs.builder()
///             .description("example")
///             .deletionWindowInDays(7)
///             .enableKeyRotation(true)
///             .policy(serializeJson(
///                 jsonObject(
///                     jsonProperty("Version", "2012-10-17"),
///                     jsonProperty("Statement", jsonArray(
///                         jsonObject(
///                             jsonProperty("Sid", "EnableRootAccess"),
///                             jsonProperty("Effect", "Allow"),
///                             jsonProperty("Principal", jsonObject(
///                                 jsonProperty("AWS", String.format("arn:%s:iam::%s:root", currentGetPartition.partition(),current.accountId()))
///                             )),
///                             jsonProperty("Action", "kms:*"),
///                             jsonProperty("Resource", "*")
///                         ),
///                         jsonObject(
///                             jsonProperty("Sid", "AllowEventBridgeServicePrincipal"),
///                             jsonProperty("Effect", "Allow"),
///                             jsonProperty("Principal", jsonObject(
///                                 jsonProperty("Service", "events.amazonaws.com")
///                             )),
///                             jsonProperty("Action", jsonArray(
///                                 "kms:Decrypt",
///                                 "kms:Encrypt",
///                                 "kms:GenerateDataKeyWithoutPlaintext",
///                                 "kms:ReEncryptFrom",
///                                 "kms:ReEncryptTo"
///                             )),
///                             jsonProperty("Resource", "*"),
///                             jsonProperty("Condition", jsonObject(
///                                 jsonProperty("StringEquals", jsonObject(
///                                     jsonProperty("aws:SourceAccount", current.accountId())
///                                 )),
///                                 jsonProperty("StringLike", jsonObject(
///                                     jsonProperty("kms:EncryptionContext:aws:events:event-busv2:arn", String.format("arn:%s:events:%s:%s:event-busv2/example/*", currentGetPartition.partition(),currentGetRegion.region(),current.accountId()))
///                                 ))
///                             ))
///                         )
///                     ))
///                 )))
///             .build());
///
///         var exampleEventBus = new EventBus("exampleEventBus", EventBusArgs.builder()
///             .name("example")
///             .description("Example event bus")
///             .encryptionConfiguration(EventBusEncryptionConfigurationArgs.builder()
///                 .kmsKeyIdentifier(example.arn())
///                 .build())
///             .storageConfiguration(EventBusStorageConfigurationArgs.builder()
///                 .retentionPeriodInDays(1)
///                 .build())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:kms:Key
///     properties:
///       description: example
///       deletionWindowInDays: 7
///       enableKeyRotation: true
///       policy:
///         fn::toJSON:
///           Version: 2012-10-17
///           Statement:
///             - Sid: EnableRootAccess
///               Effect: Allow
///               Principal:
///                 AWS: arn:${currentGetPartition.partition}:iam::${current.accountId}:root
///               Action: kms:*
///               Resource: '*'
///             - Sid: AllowEventBridgeServicePrincipal
///               Effect: Allow
///               Principal:
///                 Service: events.amazonaws.com
///               Action:
///                 - kms:Decrypt
///                 - kms:Encrypt
///                 - kms:GenerateDataKeyWithoutPlaintext
///                 - kms:ReEncryptFrom
///                 - kms:ReEncryptTo
///               Resource: '*'
///               Condition:
///                 StringEquals:
///                   aws:SourceAccount: ${current.accountId}
///                 StringLike:
///                   kms:EncryptionContext:aws:events:event-busv2:arn: arn:${currentGetPartition.partition}:events:${currentGetRegion.region}:${current.accountId}:event-busv2/example/*
///   exampleEventBus:
///     type: aws:eventbridgev2:EventBus
///     name: example
///     properties:
///       name: example
///       description: Example event bus
///       encryptionConfiguration:
///         kmsKeyIdentifier: ${example.arn}
///       storageConfiguration:
///         retentionPeriodInDays: 1
/// variables:
///   current:
///     fn::invoke:
///       function: aws:getCallerIdentity
///       arguments: {}
///   currentGetPartition:
///     fn::invoke:
///       function: aws:getPartition
///       arguments: {}
///   currentGetRegion:
///     fn::invoke:
///       function: aws:getRegion
///       arguments: {}
/// ```
///
///
/// &gt; **Note:** When removing `encryptionConfiguration` or changing the KMS key, keep the previous key enabled until the update completes. EventBridge must be able to use the current key to update the event bus.
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// - `arn` (String) ARN of the event bus.
///
///
/// Using `pulumi import`, import EventBridge V2 event buses using the `arn`. For example:
///
/// ```sh
/// $ pulumi import aws:eventbridgev2/eventBus:EventBus example arn:aws:events:us-east-1:123456789012:event-busv2/example/abcdefghij0123456789abcde
/// ```
class EventBus extends pulumi.CustomResource {
  /// ARN of the event bus.
  late final pulumi.Output<String> arn;
  /// Time the event bus was created, in RFC3339 format.
  late final pulumi.Output<String> creationTime;
  /// Description of the event bus.
  late final pulumi.Output<String?> description;
  /// Encryption configuration for the event bus. If omitted, events are encrypted with an AWS owned key. Removing it reverts the event bus to an AWS owned key. See `encryptionConfiguration` Block below.
  late final pulumi.Output<EventBusEncryptionConfiguration?> encryptionConfiguration;
  /// Time the event bus was last modified, in RFC3339 format.
  late final pulumi.Output<String> lastModifiedTime;
  /// Name of the event bus. Must start with an alphanumeric character and contain only alphanumeric characters, periods (`.`), hyphens (`-`), and underscores (`_`). Changing this value creates a new resource.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> name;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Lifecycle state of the event bus.
  late final pulumi.Output<String> state;
  /// Explanation of why the event bus is in its current state. Only set when the event bus is not `ACTIVE`.
  late final pulumi.Output<String> stateReason;
  /// Event storage configuration for the event bus. If omitted, the service default is applied. Removing it reverts the event bus to the default retention period. See `storageConfiguration` Block below.
  late final pulumi.Output<EventBusStorageConfiguration?> storageConfiguration;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  late final pulumi.Output<EventBusTimeouts?> timeouts;

  /// Creates a new [EventBus].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [EventBus]. {@macro pulumi_eventbridgev2_event_bus_event_bus_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  EventBus(
    String name, {
    EventBusArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:eventbridgev2/eventBus:EventBus',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    arn = registerOutput<String>('arn');
    creationTime = registerOutput<String>('creationTime');
    description = registerOutput<String?>('description');
    encryptionConfiguration = registerOutput<EventBusEncryptionConfiguration?>('encryptionConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EventBusEncryptionConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    lastModifiedTime = registerOutput<String>('lastModifiedTime');
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    state = registerOutput<String>('state');
    stateReason = registerOutput<String>('stateReason');
    storageConfiguration = registerOutput<EventBusStorageConfiguration?>('storageConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EventBusStorageConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    timeouts = registerOutput<EventBusTimeouts?>('timeouts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EventBusTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>()); });
  }

  /// Gets an existing [EventBus] resource's state with the given [name] and [id].
  static EventBus get(
    String name,
    pulumi.Input<String> id, {
    EventBusState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return EventBus._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  EventBus._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:eventbridgev2/eventBus:EventBus',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    arn = registerOutput<String>('arn');
    creationTime = registerOutput<String>('creationTime');
    description = registerOutput<String?>('description');
    encryptionConfiguration = registerOutput<EventBusEncryptionConfiguration?>('encryptionConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EventBusEncryptionConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    lastModifiedTime = registerOutput<String>('lastModifiedTime');
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    this.state = registerOutput<String>('state');
    stateReason = registerOutput<String>('stateReason');
    storageConfiguration = registerOutput<EventBusStorageConfiguration?>('storageConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EventBusStorageConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    timeouts = registerOutput<EventBusTimeouts?>('timeouts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EventBusTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>()); });
  }

  /// Creates a typed reference to an existing [EventBus] resource.
  EventBus.reference(String urn)
    : super(
        'aws:eventbridgev2/eventBus:EventBus',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    creationTime = registerOutput<String>('creationTime');
    description = registerOutput<String?>('description');
    encryptionConfiguration = registerOutput<EventBusEncryptionConfiguration?>('encryptionConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EventBusEncryptionConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    lastModifiedTime = registerOutput<String>('lastModifiedTime');
    this.name = registerOutput<String>('name');
    region = registerOutput<String>('region');
    state = registerOutput<String>('state');
    stateReason = registerOutput<String>('stateReason');
    storageConfiguration = registerOutput<EventBusStorageConfiguration?>('storageConfiguration', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EventBusStorageConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    timeouts = registerOutput<EventBusTimeouts?>('timeouts', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return EventBusTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>()); });
  }
}

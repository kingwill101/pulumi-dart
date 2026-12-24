import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_args.dart';
import 'topic_state.dart';

/// Provides an SNS topic resource
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const userUpdates = new aws.sns.Topic("user_updates", {name: "user-updates-topic"});
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// user_updates = aws.sns.Topic("user_updates", name="user-updates-topic")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var userUpdates = new Aws.Sns.Topic("user_updates", new()
///     {
///         Name = "user-updates-topic",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/sns"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := sns.NewTopic(ctx, "user_updates", &sns.TopicArgs{
/// 			Name: pulumi.String("user-updates-topic"),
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
/// resource "aws_sns_topic" "user_updates" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name = "user-updates-topic"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.sns.Topic;
/// import com.pulumi.aws.sns.TopicArgs;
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
///         var userUpdates = new Topic("userUpdates", TopicArgs.builder()
///             .name("user-updates-topic")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   userUpdates:
///     type: aws:sns:Topic
///     name: user_updates
///     properties:
///       name: user-updates-topic
/// ```
///
///
/// ### Example with Delivery Policy
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const userUpdates = new aws.sns.Topic("user_updates", {
///     name: "user-updates-topic",
///     deliveryPolicy: `{
///   \\"http\\": {
///     \\"defaultHealthyRetryPolicy\\": {
///       \\"minDelayTarget\\": 20,
///       \\"maxDelayTarget\\": 20,
///       \\"numRetries\\": 3,
///       \\"numMaxDelayRetries\\": 0,
///       \\"numNoDelayRetries\\": 0,
///       \\"numMinDelayRetries\\": 0,
///       \\"backoffFunction\\": \\"linear\\"
///     },
///     \\"disableSubscriptionOverrides\\": false,
///     \\"defaultThrottlePolicy\\": {
///       \\"maxReceivesPerSecond\\": 1
///     }
///   }
/// }
/// `,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// user_updates = aws.sns.Topic("user_updates",
///     name="user-updates-topic",
///     delivery_policy="""{
///   \"http\": {
///     \"defaultHealthyRetryPolicy\": {
///       \"minDelayTarget\": 20,
///       \"maxDelayTarget\": 20,
///       \"numRetries\": 3,
///       \"numMaxDelayRetries\": 0,
///       \"numNoDelayRetries\": 0,
///       \"numMinDelayRetries\": 0,
///       \"backoffFunction\": \"linear\"
///     },
///     \"disableSubscriptionOverrides\": false,
///     \"defaultThrottlePolicy\": {
///       \"maxReceivesPerSecond\": 1
///     }
///   }
/// }
/// """)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var userUpdates = new Aws.Sns.Topic("user_updates", new()
///     {
///         Name = "user-updates-topic",
///         DeliveryPolicy = @"{
///   \""http\"": {
///     \""defaultHealthyRetryPolicy\"": {
///       \""minDelayTarget\"": 20,
///       \""maxDelayTarget\"": 20,
///       \""numRetries\"": 3,
///       \""numMaxDelayRetries\"": 0,
///       \""numNoDelayRetries\"": 0,
///       \""numMinDelayRetries\"": 0,
///       \""backoffFunction\"": \""linear\""
///     },
///     \""disableSubscriptionOverrides\"": false,
///     \""defaultThrottlePolicy\"": {
///       \""maxReceivesPerSecond\"": 1
///     }
///   }
/// }
/// ",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/sns"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := sns.NewTopic(ctx, "user_updates", &sns.TopicArgs{
/// 			Name: pulumi.String("user-updates-topic"),
/// 			DeliveryPolicy: pulumi.String(`{
///   \"http\": {
///     \"defaultHealthyRetryPolicy\": {
///       \"minDelayTarget\": 20,
///       \"maxDelayTarget\": 20,
///       \"numRetries\": 3,
///       \"numMaxDelayRetries\": 0,
///       \"numNoDelayRetries\": 0,
///       \"numMinDelayRetries\": 0,
///       \"backoffFunction\": \"linear\"
///     },
///     \"disableSubscriptionOverrides\": false,
///     \"defaultThrottlePolicy\": {
///       \"maxReceivesPerSecond\": 1
///     }
///   }
/// }
/// `),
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
/// resource "aws_sns_topic" "user_updates" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name            = "user-updates-topic"
///   delivery_policy = <<EOF
/// {
///   \"http\": {
///     \"defaultHealthyRetryPolicy\": {
///       \"minDelayTarget\": 20,
///       \"maxDelayTarget\": 20,
///       \"numRetries\": 3,
///       \"numMaxDelayRetries\": 0,
///       \"numNoDelayRetries\": 0,
///       \"numMinDelayRetries\": 0,
///       \"backoffFunction\": \"linear\"
///     },
///     \"disableSubscriptionOverrides\": false,
///     \"defaultThrottlePolicy\": {
///       \"maxReceivesPerSecond\": 1
///     }
///   }
/// }
/// EOF
///
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.sns.Topic;
/// import com.pulumi.aws.sns.TopicArgs;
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
///         var userUpdates = new Topic("userUpdates", TopicArgs.builder()
///             .name("user-updates-topic")
///             .deliveryPolicy("""
/// {
///   \"http\": {
///     \"defaultHealthyRetryPolicy\": {
///       \"minDelayTarget\": 20,
///       \"maxDelayTarget\": 20,
///       \"numRetries\": 3,
///       \"numMaxDelayRetries\": 0,
///       \"numNoDelayRetries\": 0,
///       \"numMinDelayRetries\": 0,
///       \"backoffFunction\": \"linear\"
///     },
///     \"disableSubscriptionOverrides\": false,
///     \"defaultThrottlePolicy\": {
///       \"maxReceivesPerSecond\": 1
///     }
///   }
/// }
///             """)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   userUpdates:
///     type: aws:sns:Topic
///     name: user_updates
///     properties:
///       name: user-updates-topic
///       deliveryPolicy: |
///         {
///           \"http\": {
///             \"defaultHealthyRetryPolicy\": {
///               \"minDelayTarget\": 20,
///               \"maxDelayTarget\": 20,
///               \"numRetries\": 3,
///               \"numMaxDelayRetries\": 0,
///               \"numNoDelayRetries\": 0,
///               \"numMinDelayRetries\": 0,
///               \"backoffFunction\": \"linear\"
///             },
///             \"disableSubscriptionOverrides\": false,
///             \"defaultThrottlePolicy\": {
///               \"maxReceivesPerSecond\": 1
///             }
///           }
///         }
/// ```
///
///
/// ### Example with Server-side encryption (SSE)
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const userUpdates = new aws.sns.Topic("user_updates", {
///     name: "user-updates-topic",
///     kmsMasterKeyId: "alias/aws/sns",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// user_updates = aws.sns.Topic("user_updates",
///     name="user-updates-topic",
///     kms_master_key_id="alias/aws/sns")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var userUpdates = new Aws.Sns.Topic("user_updates", new()
///     {
///         Name = "user-updates-topic",
///         KmsMasterKeyId = "alias/aws/sns",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/sns"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := sns.NewTopic(ctx, "user_updates", &sns.TopicArgs{
/// 			Name:           pulumi.String("user-updates-topic"),
/// 			KmsMasterKeyId: pulumi.String("alias/aws/sns"),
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
/// resource "aws_sns_topic" "user_updates" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name              = "user-updates-topic"
///   kms_master_key_id = "alias/aws/sns"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.sns.Topic;
/// import com.pulumi.aws.sns.TopicArgs;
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
///         var userUpdates = new Topic("userUpdates", TopicArgs.builder()
///             .name("user-updates-topic")
///             .kmsMasterKeyId("alias/aws/sns")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   userUpdates:
///     type: aws:sns:Topic
///     name: user_updates
///     properties:
///       name: user-updates-topic
///       kmsMasterKeyId: alias/aws/sns
/// ```
///
///
/// ### Example with First-In-First-Out (FIFO)
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const userUpdates = new aws.sns.Topic("user_updates", {
///     name: "user-updates-topic.fifo",
///     fifoTopic: true,
///     contentBasedDeduplication: true,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// user_updates = aws.sns.Topic("user_updates",
///     name="user-updates-topic.fifo",
///     fifo_topic=True,
///     content_based_deduplication=True)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var userUpdates = new Aws.Sns.Topic("user_updates", new()
///     {
///         Name = "user-updates-topic.fifo",
///         FifoTopic = true,
///         ContentBasedDeduplication = true,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/sns"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := sns.NewTopic(ctx, "user_updates", &sns.TopicArgs{
/// 			Name:                      pulumi.String("user-updates-topic.fifo"),
/// 			FifoTopic:                 pulumi.Bool(true),
/// 			ContentBasedDeduplication: pulumi.Bool(true),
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
/// resource "aws_sns_topic" "user_updates" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                        = "user-updates-topic.fifo"
///   fifo_topic                  = true
///   content_based_deduplication = true
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.sns.Topic;
/// import com.pulumi.aws.sns.TopicArgs;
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
///         var userUpdates = new Topic("userUpdates", TopicArgs.builder()
///             .name("user-updates-topic.fifo")
///             .fifoTopic(true)
///             .contentBasedDeduplication(true)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   userUpdates:
///     type: aws:sns:Topic
///     name: user_updates
///     properties:
///       name: user-updates-topic.fifo
///       fifoTopic: true
///       contentBasedDeduplication: true
/// ```
///
///
/// ### Message Delivery Status Arguments
///
/// The `&lt;endpoint&gt;_success_feedback_role_arn` and `&lt;endpoint&gt;_failure_feedback_role_arn` arguments are used to give Amazon SNS write access to use CloudWatch Logs on your behalf. The `&lt;endpoint&gt;_success_feedback_sample_rate` argument is for specifying the sample rate percentage (0-100) of successfully delivered messages. After you configure the  `&lt;endpoint&gt;_failure_feedback_role_arn` argument, then all failed message deliveries generate CloudWatch Logs.
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// - `arn` (String) ARN of the SNS topic.
///
///
/// Using `pulumi import`, import SNS Topics using the topic `arn`. For example:
///
/// ```sh
/// $ pulumi import aws:sns/topic:Topic user_updates arn:aws:sns:us-west-2:123456789012:my-topic
/// ```
class Topic extends pulumi.CustomResource {
  /// IAM role for failure feedback
  late final pulumi.Output<String?> applicationFailureFeedbackRoleArn;

  /// The IAM role permitted to receive success feedback for this topic
  late final pulumi.Output<String?> applicationSuccessFeedbackRoleArn;

  /// Percentage of success to sample
  late final pulumi.Output<int?> applicationSuccessFeedbackSampleRate;

  /// The message archive policy for FIFO topics. More details in the [AWS documentation](https://docs.aws.amazon.com/sns/latest/dg/message-archiving-and-replay-topic-owner.html).
  late final pulumi.Output<String?> archivePolicy;

  /// The ARN of the SNS topic, as a more obvious property (clone of `id`)
  late final pulumi.Output<String> arn;

  /// The oldest timestamp at which a FIFO topic subscriber can start a replay.
  late final pulumi.Output<String> beginningArchiveTime;

  /// Enables content-based deduplication for FIFO topics. For more information, see the [related documentation](https://docs.aws.amazon.com/sns/latest/dg/fifo-message-dedup.html)
  late final pulumi.Output<bool?> contentBasedDeduplication;

  /// The SNS delivery policy. More details in the [AWS documentation](https://docs.aws.amazon.com/sns/latest/dg/DeliveryPolicies.html).
  late final pulumi.Output<String?> deliveryPolicy;

  /// The display name for the topic
  late final pulumi.Output<String?> displayName;

  /// Enables higher throughput for FIFO topics by adjusting the scope of deduplication. This attribute has two possible values, `Topic` and `MessageGroup`. For more information, see the [related documentation](https://docs.aws.amazon.com/sns/latest/dg/fifo-high-throughput.html#enable-high-throughput-on-fifo-topic).
  late final pulumi.Output<String> fifoThroughputScope;

  /// Boolean indicating whether or not to create a FIFO (first-in-first-out) topic. FIFO topics can't deliver messages to customer managed endpoints, such as email addresses, mobile apps, SMS, or HTTP(S) endpoints. These endpoint types aren't guaranteed to preserve strict message ordering. Default is `false`.
  late final pulumi.Output<bool?> fifoTopic;

  /// IAM role for failure feedback
  late final pulumi.Output<String?> firehoseFailureFeedbackRoleArn;

  /// The IAM role permitted to receive success feedback for this topic
  late final pulumi.Output<String?> firehoseSuccessFeedbackRoleArn;

  /// Percentage of success to sample
  late final pulumi.Output<int?> firehoseSuccessFeedbackSampleRate;

  /// IAM role for failure feedback
  late final pulumi.Output<String?> httpFailureFeedbackRoleArn;

  /// The IAM role permitted to receive success feedback for this topic
  late final pulumi.Output<String?> httpSuccessFeedbackRoleArn;

  /// Percentage of success to sample
  late final pulumi.Output<int?> httpSuccessFeedbackSampleRate;

  /// The ID of an AWS-managed customer master key (CMK) for Amazon SNS or a custom CMK. For more information, see [Key Terms](https://docs.aws.amazon.com/sns/latest/dg/sns-server-side-encryption.html#sse-key-terms)
  late final pulumi.Output<String?> kmsMasterKeyId;

  /// IAM role for failure feedback
  late final pulumi.Output<String?> lambdaFailureFeedbackRoleArn;

  /// The IAM role permitted to receive success feedback for this topic
  late final pulumi.Output<String?> lambdaSuccessFeedbackRoleArn;

  /// Percentage of success to sample
  late final pulumi.Output<int?> lambdaSuccessFeedbackSampleRate;

  /// The maximum size, in bytes, of a message that can be published to the topic. Valid values are `1024` to `1048576` (1 MiB). The default is `262144` (256 KiB). A topic with a `maximumMessageSize` above 256 KiB must have 100 or fewer subscriptions, and each subscription must be an Amazon SQS, Amazon Data Firehose, or AWS Lambda subscription.
  late final pulumi.Output<int> maximumMessageSize;

  /// The name of the topic. Topic names must be made up of only uppercase and lowercase ASCII letters, numbers, underscores, and hyphens, and must be between 1 and 256 characters long. For a FIFO (first-in-first-out) topic, the name must end with the `.fifo` suffix. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`
  late final pulumi.Output<String> name;

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`
  late final pulumi.Output<String> namePrefix;

  /// The AWS Account ID of the SNS topic owner
  late final pulumi.Output<String> owner;

  /// The fully-formed AWS policy as JSON.
  late final pulumi.Output<String> policy;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// If `SignatureVersion` should be [1 (SHA1) or 2 (SHA256)](https://docs.aws.amazon.com/sns/latest/dg/sns-verify-signature-of-message.html). The signature version corresponds to the hashing algorithm used while creating the signature of the notifications, subscription confirmations, or unsubscribe confirmation messages sent by Amazon SNS.
  late final pulumi.Output<int> signatureVersion;

  /// IAM role for failure feedback
  late final pulumi.Output<String?> sqsFailureFeedbackRoleArn;

  /// The IAM role permitted to receive success feedback for this topic
  late final pulumi.Output<String?> sqsSuccessFeedbackRoleArn;

  /// Percentage of success to sample
  late final pulumi.Output<int?> sqsSuccessFeedbackSampleRate;

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Tracing mode of an Amazon SNS topic. Valid values: `"PassThrough"`, `"Active"`.
  late final pulumi.Output<String> tracingConfig;

  /// Creates a new [Topic].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Topic]. {@macro pulumi_sns_topic_topic_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Topic(String name, {TopicArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'aws:sns/topic:Topic',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
      ) {
    applicationFailureFeedbackRoleArn = registerOutput<String?>(
      'applicationFailureFeedbackRoleArn',
    );
    applicationSuccessFeedbackRoleArn = registerOutput<String?>(
      'applicationSuccessFeedbackRoleArn',
    );
    applicationSuccessFeedbackSampleRate = registerOutput<int?>(
      'applicationSuccessFeedbackSampleRate',
    );
    archivePolicy = registerOutput<String?>('archivePolicy');
    arn = registerOutput<String>('arn');
    beginningArchiveTime = registerOutput<String>('beginningArchiveTime');
    contentBasedDeduplication = registerOutput<bool?>(
      'contentBasedDeduplication',
    );
    deliveryPolicy = registerOutput<String?>('deliveryPolicy');
    displayName = registerOutput<String?>('displayName');
    fifoThroughputScope = registerOutput<String>('fifoThroughputScope');
    fifoTopic = registerOutput<bool?>('fifoTopic');
    firehoseFailureFeedbackRoleArn = registerOutput<String?>(
      'firehoseFailureFeedbackRoleArn',
    );
    firehoseSuccessFeedbackRoleArn = registerOutput<String?>(
      'firehoseSuccessFeedbackRoleArn',
    );
    firehoseSuccessFeedbackSampleRate = registerOutput<int?>(
      'firehoseSuccessFeedbackSampleRate',
    );
    httpFailureFeedbackRoleArn = registerOutput<String?>(
      'httpFailureFeedbackRoleArn',
    );
    httpSuccessFeedbackRoleArn = registerOutput<String?>(
      'httpSuccessFeedbackRoleArn',
    );
    httpSuccessFeedbackSampleRate = registerOutput<int?>(
      'httpSuccessFeedbackSampleRate',
    );
    kmsMasterKeyId = registerOutput<String?>('kmsMasterKeyId');
    lambdaFailureFeedbackRoleArn = registerOutput<String?>(
      'lambdaFailureFeedbackRoleArn',
    );
    lambdaSuccessFeedbackRoleArn = registerOutput<String?>(
      'lambdaSuccessFeedbackRoleArn',
    );
    lambdaSuccessFeedbackSampleRate = registerOutput<int?>(
      'lambdaSuccessFeedbackSampleRate',
    );
    maximumMessageSize = registerOutput<int>('maximumMessageSize');
    this.name = registerOutput<String>('name');
    namePrefix = registerOutput<String>('namePrefix');
    owner = registerOutput<String>('owner');
    policy = registerOutput<String>('policy');
    region = registerOutput<String>('region');
    signatureVersion = registerOutput<int>('signatureVersion');
    sqsFailureFeedbackRoleArn = registerOutput<String?>(
      'sqsFailureFeedbackRoleArn',
    );
    sqsSuccessFeedbackRoleArn = registerOutput<String?>(
      'sqsSuccessFeedbackRoleArn',
    );
    sqsSuccessFeedbackSampleRate = registerOutput<int?>(
      'sqsSuccessFeedbackSampleRate',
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
    tracingConfig = registerOutput<String>('tracingConfig');
  }

  /// Gets an existing [Topic] resource's state with the given [name] and [id].
  static Topic get(
    String name,
    pulumi.Input<String> id, {
    TopicState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Topic._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Topic._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:sns/topic:Topic',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    applicationFailureFeedbackRoleArn = registerOutput<String?>(
      'applicationFailureFeedbackRoleArn',
    );
    applicationSuccessFeedbackRoleArn = registerOutput<String?>(
      'applicationSuccessFeedbackRoleArn',
    );
    applicationSuccessFeedbackSampleRate = registerOutput<int?>(
      'applicationSuccessFeedbackSampleRate',
    );
    archivePolicy = registerOutput<String?>('archivePolicy');
    arn = registerOutput<String>('arn');
    beginningArchiveTime = registerOutput<String>('beginningArchiveTime');
    contentBasedDeduplication = registerOutput<bool?>(
      'contentBasedDeduplication',
    );
    deliveryPolicy = registerOutput<String?>('deliveryPolicy');
    displayName = registerOutput<String?>('displayName');
    fifoThroughputScope = registerOutput<String>('fifoThroughputScope');
    fifoTopic = registerOutput<bool?>('fifoTopic');
    firehoseFailureFeedbackRoleArn = registerOutput<String?>(
      'firehoseFailureFeedbackRoleArn',
    );
    firehoseSuccessFeedbackRoleArn = registerOutput<String?>(
      'firehoseSuccessFeedbackRoleArn',
    );
    firehoseSuccessFeedbackSampleRate = registerOutput<int?>(
      'firehoseSuccessFeedbackSampleRate',
    );
    httpFailureFeedbackRoleArn = registerOutput<String?>(
      'httpFailureFeedbackRoleArn',
    );
    httpSuccessFeedbackRoleArn = registerOutput<String?>(
      'httpSuccessFeedbackRoleArn',
    );
    httpSuccessFeedbackSampleRate = registerOutput<int?>(
      'httpSuccessFeedbackSampleRate',
    );
    kmsMasterKeyId = registerOutput<String?>('kmsMasterKeyId');
    lambdaFailureFeedbackRoleArn = registerOutput<String?>(
      'lambdaFailureFeedbackRoleArn',
    );
    lambdaSuccessFeedbackRoleArn = registerOutput<String?>(
      'lambdaSuccessFeedbackRoleArn',
    );
    lambdaSuccessFeedbackSampleRate = registerOutput<int?>(
      'lambdaSuccessFeedbackSampleRate',
    );
    maximumMessageSize = registerOutput<int>('maximumMessageSize');
    this.name = registerOutput<String>('name');
    namePrefix = registerOutput<String>('namePrefix');
    owner = registerOutput<String>('owner');
    policy = registerOutput<String>('policy');
    region = registerOutput<String>('region');
    signatureVersion = registerOutput<int>('signatureVersion');
    sqsFailureFeedbackRoleArn = registerOutput<String?>(
      'sqsFailureFeedbackRoleArn',
    );
    sqsSuccessFeedbackRoleArn = registerOutput<String?>(
      'sqsSuccessFeedbackRoleArn',
    );
    sqsSuccessFeedbackSampleRate = registerOutput<int?>(
      'sqsSuccessFeedbackSampleRate',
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
    tracingConfig = registerOutput<String>('tracingConfig');
  }

  /// Creates a typed reference to an existing [Topic] resource.
  Topic.reference(String urn)
    : super(
        'aws:sns/topic:Topic',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    applicationFailureFeedbackRoleArn = registerOutput<String?>(
      'applicationFailureFeedbackRoleArn',
    );
    applicationSuccessFeedbackRoleArn = registerOutput<String?>(
      'applicationSuccessFeedbackRoleArn',
    );
    applicationSuccessFeedbackSampleRate = registerOutput<int?>(
      'applicationSuccessFeedbackSampleRate',
    );
    archivePolicy = registerOutput<String?>('archivePolicy');
    arn = registerOutput<String>('arn');
    beginningArchiveTime = registerOutput<String>('beginningArchiveTime');
    contentBasedDeduplication = registerOutput<bool?>(
      'contentBasedDeduplication',
    );
    deliveryPolicy = registerOutput<String?>('deliveryPolicy');
    displayName = registerOutput<String?>('displayName');
    fifoThroughputScope = registerOutput<String>('fifoThroughputScope');
    fifoTopic = registerOutput<bool?>('fifoTopic');
    firehoseFailureFeedbackRoleArn = registerOutput<String?>(
      'firehoseFailureFeedbackRoleArn',
    );
    firehoseSuccessFeedbackRoleArn = registerOutput<String?>(
      'firehoseSuccessFeedbackRoleArn',
    );
    firehoseSuccessFeedbackSampleRate = registerOutput<int?>(
      'firehoseSuccessFeedbackSampleRate',
    );
    httpFailureFeedbackRoleArn = registerOutput<String?>(
      'httpFailureFeedbackRoleArn',
    );
    httpSuccessFeedbackRoleArn = registerOutput<String?>(
      'httpSuccessFeedbackRoleArn',
    );
    httpSuccessFeedbackSampleRate = registerOutput<int?>(
      'httpSuccessFeedbackSampleRate',
    );
    kmsMasterKeyId = registerOutput<String?>('kmsMasterKeyId');
    lambdaFailureFeedbackRoleArn = registerOutput<String?>(
      'lambdaFailureFeedbackRoleArn',
    );
    lambdaSuccessFeedbackRoleArn = registerOutput<String?>(
      'lambdaSuccessFeedbackRoleArn',
    );
    lambdaSuccessFeedbackSampleRate = registerOutput<int?>(
      'lambdaSuccessFeedbackSampleRate',
    );
    maximumMessageSize = registerOutput<int>('maximumMessageSize');
    name = registerOutput<String>('name');
    namePrefix = registerOutput<String>('namePrefix');
    owner = registerOutput<String>('owner');
    policy = registerOutput<String>('policy');
    region = registerOutput<String>('region');
    signatureVersion = registerOutput<int>('signatureVersion');
    sqsFailureFeedbackRoleArn = registerOutput<String?>(
      'sqsFailureFeedbackRoleArn',
    );
    sqsSuccessFeedbackRoleArn = registerOutput<String?>(
      'sqsSuccessFeedbackRoleArn',
    );
    sqsSuccessFeedbackSampleRate = registerOutput<int?>(
      'sqsSuccessFeedbackSampleRate',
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
    tracingConfig = registerOutput<String>('tracingConfig');
  }
}

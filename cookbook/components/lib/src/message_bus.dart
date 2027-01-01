import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/sns.dart' as aws_sns;
import 'package:pulumi_aws/sqs.dart' as aws_sqs;

/// Minimal publish/consume contract shared by the application recipes.
abstract interface class MessageBus {
  pulumi.Output<String> get topic;
  pulumi.Output<String> get subscription;
}

class AwsMessageBus extends pulumi.ComponentResource implements MessageBus {
  late final aws_sns.Topic topicResource;
  late final aws_sqs.Queue queueResource;
  @override
  late final pulumi.Output<String> topic;
  @override
  late final pulumi.Output<String> subscription;

  AwsMessageBus(
    String name, {
    required pulumi.Input<String> region,
    pulumi.Input<Map<String, String>>? tags,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:aws:MessageBus',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    final childOptions = pulumi.CustomResourceOptions(parent: this);
    topicResource = aws_sns.Topic(
      '$name-topic',
      args: aws_sns.TopicArgs(
        name: '$name-topic'.output(),
        region: region,
        tags: tags,
      ),
      options: childOptions,
    );
    queueResource = aws_sqs.Queue(
      '$name-queue',
      args: aws_sqs.QueueArgs(
        name: '$name-queue'.output(),
        region: region,
        tags: tags,
      ),
      options: childOptions,
    );
    final policy =
        pulumi.Output.all<dynamic>([
          queueResource.arn,
          topicResource.arn,
        ]).apply<String>((values) {
          return jsonEncode({
            'Version': '2012-10-17',
            'Statement': [
              {
                'Effect': 'Allow',
                'Principal': {'Service': 'sns.amazonaws.com'},
                'Action': 'sqs:SendMessage',
                'Resource': values[0],
                'Condition': {
                  'ArnEquals': {'aws:SourceArn': values[1]},
                },
              },
            ],
          });
        });
    final queuePolicy = aws_sqs.QueuePolicy(
      '$name-queue-policy',
      args: aws_sqs.QueuePolicyArgs(
        queueUrl: queueResource.url,
        policy: policy,
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [queueResource],
      ),
    );
    aws_sns.TopicSubscription(
      '$name-subscription',
      args: aws_sns.TopicSubscriptionArgs(
        topic: topicResource.arn,
        protocol: 'sqs'.output(),
        endpoint: queueResource.arn,
        region: region,
        rawMessageDelivery: true.output(),
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [topicResource, queueResource, queuePolicy],
      ),
    );
    topic = topicResource.arn;
    subscription = queueResource.url;
    registerOutputs({'topic': topic, 'subscription': subscription});
  }
}

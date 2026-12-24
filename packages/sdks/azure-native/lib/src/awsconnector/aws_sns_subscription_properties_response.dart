// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of awsSnsSubscription
class const AwsSnsSubscriptionPropertiesResponse({
  /// &lt;p&gt;The subscription's endpoint (format depends on the protocol).&lt;/p&gt;
  final pulumi.Input<String?>? endpoint,

  /// &lt;p&gt;The subscription's owner.&lt;/p&gt;
  final pulumi.Input<String?>? owner,

  /// &lt;p&gt;The subscription's protocol.&lt;/p&gt;
  final pulumi.Input<String?>? protocol,

  /// &lt;p&gt;The subscription's ARN.&lt;/p&gt;
  final pulumi.Input<String?>? subscriptionArn,

  /// &lt;p&gt;The ARN of the subscription's topic.&lt;/p&gt;
  final pulumi.Input<String?>? topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'owner': ?owner,
      'protocol': ?protocol,
      'subscriptionArn': ?subscriptionArn,
      'topicArn': ?topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      subscriptionArn: pulumi.decodeOptionalInput(
        map['subscriptionArn'],
        pulumi.decodeString,
      ),
      topicArn: pulumi.decodeOptionalInput(
        map['topicArn'],
        pulumi.decodeString,
      ),
    );
  }
}

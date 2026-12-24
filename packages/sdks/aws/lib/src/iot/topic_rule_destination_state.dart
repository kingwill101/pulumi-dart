// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'topic_rule_destination_vpc_configuration.dart';

/// Input properties used for looking up and filtering TopicRuleDestination resources.
class const TopicRuleDestinationState({
  /// The ARN of the topic rule destination
  final pulumi.Input<String?>? arn,

  /// Whether or not to enable the destination. Default: `true`.
  final pulumi.Input<bool?>? enabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration of the VPC connection. For more info, see the [AWS documentation](https://docs.aws.amazon.com/iot/latest/developerguide/vpc-rule-action.html).
  final pulumi.Input<TopicRuleDestinationVpcConfiguration?>? vpcConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'enabled': ?enabled,
      'region': ?region,
      'vpcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TopicRuleDestinationVpcConfiguration,
            Map<String, dynamic>
          >(vpcConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpcConfiguration'],
        TopicRuleDestinationVpcConfiguration.fromMap,
      ),
    );
  }
}

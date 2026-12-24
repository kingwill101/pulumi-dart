// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// ARN of the Application.
  final pulumi.Input<String?>? arn,

  /// Whether to automatically configure unmonitored resources in the resource group.
  final pulumi.Input<bool?>? autoConfigEnabled,

  /// Configures all of the resources in the resource group by applying the recommended configurations.
  final pulumi.Input<bool?>? autoCreate,

  /// Whether to enable Application Insights to listen to CloudWatch events for the application resources, such as instance terminated, failed deployment, and others.
  final pulumi.Input<bool?>? cweMonitorEnabled,

  /// Application Insights can create applications based on a resource group or on an account. To create an account-based application using all of the resources in the account, set this parameter to `ACCOUNT_BASED`.
  final pulumi.Input<String?>? groupingType,

  /// When set to `true`, creates opsItems for any problems detected on an application.
  final pulumi.Input<bool?>? opsCenterEnabled,

  /// SNS topic provided to Application Insights that is associated to the created opsItem. Allows you to receive notifications for updates to the opsItem.
  final pulumi.Input<String?>? opsItemSnsTopicArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the resource group.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? resourceGroupName,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoConfigEnabled': ?autoConfigEnabled,
      'autoCreate': ?autoCreate,
      'cweMonitorEnabled': ?cweMonitorEnabled,
      'groupingType': ?groupingType,
      'opsCenterEnabled': ?opsCenterEnabled,
      'opsItemSnsTopicArn': ?opsItemSnsTopicArn,
      'region': ?region,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoConfigEnabled: pulumi.decodeOptionalInput(
        map['autoConfigEnabled'],
        pulumi.decodeBool,
      ),
      autoCreate: pulumi.decodeOptionalInput(
        map['autoCreate'],
        pulumi.decodeBool,
      ),
      cweMonitorEnabled: pulumi.decodeOptionalInput(
        map['cweMonitorEnabled'],
        pulumi.decodeBool,
      ),
      groupingType: pulumi.decodeOptionalInput(
        map['groupingType'],
        pulumi.decodeString,
      ),
      opsCenterEnabled: pulumi.decodeOptionalInput(
        map['opsCenterEnabled'],
        pulumi.decodeBool,
      ),
      opsItemSnsTopicArn: pulumi.decodeOptionalInput(
        map['opsItemSnsTopicArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

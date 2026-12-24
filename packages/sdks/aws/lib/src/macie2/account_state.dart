// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Account resources.
class const AccountState({
  /// Date and time, in UTC and extended RFC 3339 format, when the Amazon Macie account was created.
  final pulumi.Input<String?>? createdAt,

  /// How often to publish updates to policy findings for the account. This includes publishing updates to AWS Security Hub and Amazon EventBridge (formerly called Amazon CloudWatch Events). Valid values are `FIFTEEN_MINUTES`, `ONE_HOUR` or `SIX_HOURS`.
  final pulumi.Input<String?>? findingPublishingFrequency,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the service-linked role that allows Macie to monitor and analyze data in AWS resources for the account.
  final pulumi.Input<String?>? serviceRole,

  /// Status for the account. To enable Amazon Macie and start all Macie activities for the account, set this value to `ENABLED`. Valid values are `ENABLED` or `PAUSED`.
  final pulumi.Input<String?>? status,

  /// Date and time, in UTC and extended RFC 3339 format, of the most recent change to the status of the Macie account.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'findingPublishingFrequency': ?findingPublishingFrequency,
      'region': ?region,
      'serviceRole': ?serviceRole,
      'status': ?status,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      findingPublishingFrequency: pulumi.decodeOptionalInput(
        map['findingPublishingFrequency'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}

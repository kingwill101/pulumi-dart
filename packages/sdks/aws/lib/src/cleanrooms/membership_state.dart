// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'membership_default_result_configuration.dart';
import 'membership_payment_configuration.dart';

/// Input properties used for looking up and filtering Membership resources.
class const MembershipState({
  /// The ARN of the membership.
  final pulumi.Input<String?>? arn,

  /// The ARN of the joined collaboration.
  final pulumi.Input<String?>? collaborationArn,

  /// The account ID of the collaboration's creator.
  final pulumi.Input<String?>? collaborationCreatorAccountId,

  /// The display name of the collaboration's creator.
  final pulumi.Input<String?>? collaborationCreatorDisplayName,

  /// The ID of the collaboration to which the member was invited.
  final pulumi.Input<String?>? collaborationId,

  /// The name of the joined collaboration.
  final pulumi.Input<String?>? collaborationName,

  /// The date and time the membership was created.
  final pulumi.Input<String?>? createTime,

  /// The default configuration for a query result.
  final pulumi.Input<MembershipDefaultResultConfiguration?>?
  defaultResultConfiguration,

  /// The list of abilities for the invited member.
  final pulumi.Input<List<String>?>? memberAbilities,
  final pulumi.Input<MembershipPaymentConfiguration?>? paymentConfiguration,

  /// An indicator as to whether query logging has been enabled or disabled for the membership.
  final pulumi.Input<String?>? queryLogStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The status of the membership.
  final pulumi.Input<String?>? status,

  /// Key value pairs which tag the membership.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The date and time the membership was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'collaborationArn': ?collaborationArn,
      'collaborationCreatorAccountId': ?collaborationCreatorAccountId,
      'collaborationCreatorDisplayName': ?collaborationCreatorDisplayName,
      'collaborationId': ?collaborationId,
      'collaborationName': ?collaborationName,
      'createTime': ?createTime,
      'defaultResultConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MembershipDefaultResultConfiguration,
            Map<String, dynamic>
          >(defaultResultConfiguration, (value) => value.toMap()),
      'memberAbilities': ?memberAbilities,
      'paymentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MembershipPaymentConfiguration,
            Map<String, dynamic>
          >(paymentConfiguration, (value) => value.toMap()),
      'queryLogStatus': ?queryLogStatus,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      collaborationArn: pulumi.decodeOptionalInput(
        map['collaborationArn'],
        pulumi.decodeString,
      ),
      collaborationCreatorAccountId: pulumi.decodeOptionalInput(
        map['collaborationCreatorAccountId'],
        pulumi.decodeString,
      ),
      collaborationCreatorDisplayName: pulumi.decodeOptionalInput(
        map['collaborationCreatorDisplayName'],
        pulumi.decodeString,
      ),
      collaborationId: pulumi.decodeOptionalInput(
        map['collaborationId'],
        pulumi.decodeString,
      ),
      collaborationName: pulumi.decodeOptionalInput(
        map['collaborationName'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      defaultResultConfiguration: pulumi.decodeOptionalObjectInput(
        map['defaultResultConfiguration'],
        MembershipDefaultResultConfiguration.fromMap,
      ),
      memberAbilities: pulumi.decodeOptionalInput(
        map['memberAbilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      paymentConfiguration: pulumi.decodeOptionalObjectInput(
        map['paymentConfiguration'],
        MembershipPaymentConfiguration.fromMap,
      ),
      queryLogStatus: pulumi.decodeOptionalInput(
        map['queryLogStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}

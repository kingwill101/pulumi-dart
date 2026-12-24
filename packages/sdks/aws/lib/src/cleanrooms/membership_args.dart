// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'membership_default_result_configuration.dart';
import 'membership_payment_configuration.dart';

/// {@template pulumi_cleanrooms_membership_membership_args_doc}
/// The set of arguments for Membership.
/// {@endtemplate}
/// {@macro pulumi_cleanrooms_membership_membership_args_doc}
class const MembershipArgs({
  /// The ID of the collaboration to which the member was invited.
  required final pulumi.Input<String> collaborationId,

  /// The default configuration for a query result.
  final pulumi.Input<MembershipDefaultResultConfiguration?>?
  defaultResultConfiguration,
  final pulumi.Input<MembershipPaymentConfiguration?>? paymentConfiguration,

  /// An indicator as to whether query logging has been enabled or disabled for the membership.
  required final pulumi.Input<String> queryLogStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key value pairs which tag the membership.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collaborationId': collaborationId,
      'defaultResultConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MembershipDefaultResultConfiguration,
            Map<String, dynamic>
          >(defaultResultConfiguration, (value) => value.toMap()),
      'paymentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MembershipPaymentConfiguration,
            Map<String, dynamic>
          >(paymentConfiguration, (value) => value.toMap()),
      'queryLogStatus': queryLogStatus,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collaborationId: pulumi.decodeInput(
        map['collaborationId'],
        pulumi.decodeString,
      ),
      defaultResultConfiguration: pulumi.decodeOptionalObjectInput(
        map['defaultResultConfiguration'],
        MembershipDefaultResultConfiguration.fromMap,
      ),
      paymentConfiguration: pulumi.decodeOptionalObjectInput(
        map['paymentConfiguration'],
        MembershipPaymentConfiguration.fromMap,
      ),
      queryLogStatus: pulumi.decodeInput(
        map['queryLogStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

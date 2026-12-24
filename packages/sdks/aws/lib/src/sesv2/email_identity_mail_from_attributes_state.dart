// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EmailIdentityMailFromAttributes resources.
class const EmailIdentityMailFromAttributesState({
  /// Action to take if the required MX record isn't found when you send an email. Valid values: `USE_DEFAULT_VALUE`, `REJECT_MESSAGE`.
  final pulumi.Input<String?>? behaviorOnMxFailure,

  /// Verified email identity.
  final pulumi.Input<String?>? emailIdentity,

  /// Custom MAIL FROM domain that you want the verified identity to use. Required if `behaviorOnMxFailure` is `REJECT_MESSAGE`.
  final pulumi.Input<String?>? mailFromDomain,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behaviorOnMxFailure': ?behaviorOnMxFailure,
      'emailIdentity': ?emailIdentity,
      'mailFromDomain': ?mailFromDomain,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behaviorOnMxFailure: pulumi.decodeOptionalInput(
        map['behaviorOnMxFailure'],
        pulumi.decodeString,
      ),
      emailIdentity: pulumi.decodeOptionalInput(
        map['emailIdentity'],
        pulumi.decodeString,
      ),
      mailFromDomain: pulumi.decodeOptionalInput(
        map['mailFromDomain'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

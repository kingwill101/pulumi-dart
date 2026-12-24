// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sesv2_email_identity_mail_from_attributes_email_identity_mail_from_attributes_args_doc}
/// The set of arguments for EmailIdentityMailFromAttributes.
/// {@endtemplate}
/// {@macro pulumi_sesv2_email_identity_mail_from_attributes_email_identity_mail_from_attributes_args_doc}
class const EmailIdentityMailFromAttributesArgs({
  /// Action to take if the required MX record isn't found when you send an email. Valid values: `USE_DEFAULT_VALUE`, `REJECT_MESSAGE`.
  final pulumi.Input<String?>? behaviorOnMxFailure,

  /// Verified email identity.
  required final pulumi.Input<String> emailIdentity,

  /// Custom MAIL FROM domain that you want the verified identity to use. Required if `behaviorOnMxFailure` is `REJECT_MESSAGE`.
  final pulumi.Input<String?>? mailFromDomain,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behaviorOnMxFailure': ?behaviorOnMxFailure,
      'emailIdentity': emailIdentity,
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
      emailIdentity: pulumi.decodeInput(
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sesv2_get_email_identity_mail_from_attributes_get_email_identity_mail_from_attributes_args_doc}
/// Arguments for getEmailIdentityMailFromAttributes.
/// {@endtemplate}
/// {@macro pulumi_sesv2_get_email_identity_mail_from_attributes_get_email_identity_mail_from_attributes_args_doc}
class const GetEmailIdentityMailFromAttributesArgs({
  /// Name of the email identity.
  required final pulumi.Input<String> emailIdentity,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'emailIdentity': emailIdentity, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailIdentity: pulumi.decodeInput(
        map['emailIdentity'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

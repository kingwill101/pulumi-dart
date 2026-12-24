// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ses_mail_from_mail_from_args_doc}
/// The set of arguments for MailFrom.
/// {@endtemplate}
/// {@macro pulumi_ses_mail_from_mail_from_args_doc}
class const MailFromArgs({
  /// Action that you want Amazon SES to take if it cannot successfully read the required MX record when you send an email. Defaults to `UseDefaultValue`. See the [SES API documentation](https://docs.aws.amazon.com/ses/latest/APIReference/API_SetIdentityMailFromDomain.html) for more information.
  final pulumi.Input<String?>? behaviorOnMxFailure,

  /// Verified domain name or email identity to generate DKIM tokens for.
  required final pulumi.Input<String> domain,

  /// Subdomain (of above domain) which is to be used as MAIL FROM address (Required for DMARC validation)
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> mailFromDomain,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behaviorOnMxFailure': ?behaviorOnMxFailure,
      'domain': domain,
      'mailFromDomain': mailFromDomain,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behaviorOnMxFailure: pulumi.decodeOptionalInput(
        map['behaviorOnMxFailure'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      mailFromDomain: pulumi.decodeInput(
        map['mailFromDomain'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

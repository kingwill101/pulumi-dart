// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_identity_dkim_signing_attributes.dart';

/// {@template pulumi_sesv2_email_identity_email_identity_args_doc}
/// The set of arguments for EmailIdentity.
/// {@endtemplate}
/// {@macro pulumi_sesv2_email_identity_email_identity_args_doc}
class const EmailIdentityArgs({
  /// Configuration set to use by default when sending from this identity. Any configuration set defined in the email sending request takes precedence.
  final pulumi.Input<String?>? configurationSetName,

  /// Configuration block for the DKIM authentication settings for an email domain identity. See `dkimSigningAttributes` Block below.
  final pulumi.Input<EmailIdentityDkimSigningAttributes?>?
  dkimSigningAttributes,

  /// Email address or domain to verify.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> emailIdentity,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationSetName': ?configurationSetName,
      'dkimSigningAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            EmailIdentityDkimSigningAttributes,
            Map<String, dynamic>
          >(dkimSigningAttributes, (value) => value.toMap()),
      'emailIdentity': emailIdentity,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationSetName: pulumi.decodeOptionalInput(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      dkimSigningAttributes: pulumi.decodeOptionalObjectInput(
        map['dkimSigningAttributes'],
        EmailIdentityDkimSigningAttributes.fromMap,
      ),
      emailIdentity: pulumi.decodeInput(
        map['emailIdentity'],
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sesv2_email_identity_feedback_attributes_email_identity_feedback_attributes_args_doc}
/// The set of arguments for EmailIdentityFeedbackAttributes.
/// {@endtemplate}
/// {@macro pulumi_sesv2_email_identity_feedback_attributes_email_identity_feedback_attributes_args_doc}
class const EmailIdentityFeedbackAttributesArgs({
  /// Sets the feedback forwarding configuration for the identity.
  final pulumi.Input<bool?>? emailForwardingEnabled,

  /// Email identity.
  required final pulumi.Input<String> emailIdentity,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailForwardingEnabled': ?emailForwardingEnabled,
      'emailIdentity': emailIdentity,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailForwardingEnabled: pulumi.decodeOptionalInput(
        map['emailForwardingEnabled'],
        pulumi.decodeBool,
      ),
      emailIdentity: pulumi.decodeInput(
        map['emailIdentity'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

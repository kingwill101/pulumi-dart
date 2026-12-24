// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_identity_dkim_signing_attributes.dart';

/// Input properties used for looking up and filtering EmailIdentity resources.
class const EmailIdentityState({
  /// ARN of the Email Identity.
  final pulumi.Input<String?>? arn,

  /// Configuration set to use by default when sending from this identity. Any configuration set defined in the email sending request takes precedence.
  final pulumi.Input<String?>? configurationSetName,

  /// Configuration block for the DKIM authentication settings for an email domain identity. See `dkimSigningAttributes` Block below.
  final pulumi.Input<EmailIdentityDkimSigningAttributes?>?
  dkimSigningAttributes,

  /// Email address or domain to verify.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? emailIdentity,

  /// Email identity type. Valid values: `EMAIL_ADDRESS`, `DOMAIN`.
  final pulumi.Input<String?>? identityType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Verification status of the identity. One of `PENDING`, `SUCCESS`, `FAILED`, `TEMPORARY_FAILURE`, and `NOT_STARTED`.
  final pulumi.Input<String?>? verificationStatus,

  /// Whether the identity is verified.
  final pulumi.Input<bool?>? verifiedForSendingStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configurationSetName': ?configurationSetName,
      'dkimSigningAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            EmailIdentityDkimSigningAttributes,
            Map<String, dynamic>
          >(dkimSigningAttributes, (value) => value.toMap()),
      'emailIdentity': ?emailIdentity,
      'identityType': ?identityType,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'verificationStatus': ?verificationStatus,
      'verifiedForSendingStatus': ?verifiedForSendingStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configurationSetName: pulumi.decodeOptionalInput(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      dkimSigningAttributes: pulumi.decodeOptionalObjectInput(
        map['dkimSigningAttributes'],
        EmailIdentityDkimSigningAttributes.fromMap,
      ),
      emailIdentity: pulumi.decodeOptionalInput(
        map['emailIdentity'],
        pulumi.decodeString,
      ),
      identityType: pulumi.decodeOptionalInput(
        map['identityType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      verificationStatus: pulumi.decodeOptionalInput(
        map['verificationStatus'],
        pulumi.decodeString,
      ),
      verifiedForSendingStatus: pulumi.decodeOptionalInput(
        map['verifiedForSendingStatus'],
        pulumi.decodeBool,
      ),
    );
  }
}

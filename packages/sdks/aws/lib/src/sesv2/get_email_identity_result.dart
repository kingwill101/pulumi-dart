// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_identity_dkim_signing_attribute.dart';

/// Result data returned by getEmailIdentity.
class const GetEmailIdentityResult({
  /// ARN of the Email Identity.
  final String? arn,

  /// Configuration set associated with the email identity.
  final String? configurationSetName,

  /// List of objects that contains at most one element with information about the private key and selector that you want to use to configure DKIM for the identity for Bring Your Own DKIM (BYODKIM) for the identity, or, configures the key length to be used for Easy DKIM.
  final List<GetEmailIdentityDkimSigningAttribute>? dkimSigningAttributes,
  final String? emailIdentity,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Email identity type. Valid values: `EMAIL_ADDRESS`, `DOMAIN`.
  final String? identityType,
  final String? region,

  /// Key-value mapping of resource tags.
  final Map<String, String>? tags,

  /// Verification status of the identity. The status can be one of the following: `PENDING`, `SUCCESS`, `FAILED`, `TEMPORARY_FAILURE`, and `NOT_STARTED`.
  final String? verificationStatus,

  /// Whether or not the identity is verified.
  final bool? verifiedForSendingStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configurationSetName': ?configurationSetName,
      'dkimSigningAttributes': ?switch (dkimSigningAttributes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailIdentityDkimSigningAttribute,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'emailIdentity': ?emailIdentity,
      'id': ?id,
      'identityType': ?identityType,
      'region': ?region,
      'tags': ?tags,
      'verificationStatus': ?verificationStatus,
      'verifiedForSendingStatus': ?verifiedForSendingStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      configurationSetName: pulumi.decodeOptional(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      dkimSigningAttributes: pulumi.decodeOptional(
        map['dkimSigningAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailIdentityDkimSigningAttribute.fromMap,
        ),
      ),
      emailIdentity: pulumi.decodeOptional(
        map['emailIdentity'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityType: pulumi.decodeOptional(
        map['identityType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      verificationStatus: pulumi.decodeOptional(
        map['verificationStatus'],
        pulumi.decodeString,
      ),
      verifiedForSendingStatus: pulumi.decodeOptional(
        map['verifiedForSendingStatus'],
        pulumi.decodeBool,
      ),
    );
  }
}

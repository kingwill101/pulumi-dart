// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEmailIdentityMailFromAttributes.
class const GetEmailIdentityMailFromAttributesResult({
  /// Action to take if the required MX record isn't found when you send an email. Valid values: `USE_DEFAULT_VALUE`, `REJECT_MESSAGE`.
  final String? behaviorOnMxFailure,
  final String? emailIdentity,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Custom MAIL FROM domain that you want the verified identity to use.
  final String? mailFromDomain,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behaviorOnMxFailure': ?behaviorOnMxFailure,
      'emailIdentity': ?emailIdentity,
      'id': ?id,
      'mailFromDomain': ?mailFromDomain,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behaviorOnMxFailure: pulumi.decodeOptional(
        map['behaviorOnMxFailure'],
        pulumi.decodeString,
      ),
      emailIdentity: pulumi.decodeOptional(
        map['emailIdentity'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mailFromDomain: pulumi.decodeOptional(
        map['mailFromDomain'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}

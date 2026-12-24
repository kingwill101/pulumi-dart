// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAgreement.
class const GetAgreementResult({
  /// Whether the Marketplace Agreement has been accepted.
  final bool? accepted,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? licenseTextLink,
  final String? offer,
  final String? plan,
  final String? privacyPolicyLink,
  final String? publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accepted': ?accepted,
      'id': ?id,
      'licenseTextLink': ?licenseTextLink,
      'offer': ?offer,
      'plan': ?plan,
      'privacyPolicyLink': ?privacyPolicyLink,
      'publisher': ?publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accepted: pulumi.decodeOptional(map['accepted'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      licenseTextLink: pulumi.decodeOptional(
        map['licenseTextLink'],
        pulumi.decodeString,
      ),
      offer: pulumi.decodeOptional(map['offer'], pulumi.decodeString),
      plan: pulumi.decodeOptional(map['plan'], pulumi.decodeString),
      privacyPolicyLink: pulumi.decodeOptional(
        map['privacyPolicyLink'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptional(map['publisher'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getByoIpPrefix.
class const GetByoIpPrefixResult({
  /// Identifier of a Cloudflare account.
  final String? accountId,

  /// Prefix advertisement status to the Internet. This field is only not 'null' if on demand is enabled.
  final bool? advertised,

  /// Last time the advertisement status was changed. This field is only not 'null' if on demand is enabled.
  final String? advertisedModifiedAt,

  /// Approval state of the prefix (P = pending, V = approved). Approval does not advertise the prefix or activate traffic.
  final String? approved,

  /// Autonomous System Number (ASN) the prefix will be advertised under. Use 13335 for Cloudflare's ASN, or your own ASN as an integer without the AS prefix. The IRR route and RPKI ROA must authorize this ASN.
  final int? asn,

  /// State of ASN ownership validation for a customer-owned Autonomous System Number (ASN). Returned when an ASN ownership validation result exists. Omitted when validation does not apply, such as for Cloudflare-owned ASNs. Verification is reused for prefixes with the same account and ASN. Refer to [ASN ownership validation states](https://developers.cloudflare.com/byoip/troubleshooting/prefix-validation/#asn-ownership-validation) for state meanings and resolutions.
  /// Available values: "pending", "valid", "missing", "invalid".
  final String? asnOwnershipValidationState,

  /// State of Autonomous System Provider Authorization (ASPA) validation for a customer-owned ASN. Returned when an ASPA validation result exists. Publishing an ASPA is optional. A published ASPA must authorize AS13335 as a provider. An invalid result blocks approval. If omitted, no ASPA validation result is available. Omission does not indicate successful validation or confirm that no ASPA exists. Refer to [ASPA validation states](https://developers.cloudflare.com/byoip/troubleshooting/prefix-validation/#aspa-validation) for state meanings and resolutions, and [ASPA authorization](https://developers.cloudflare.com/byoip/concepts/route-filtering-rpki/#aspa-authorization) for publication guidance.
  /// Available values: "pending", "valid", "invalid".
  final String? aspaValidationState,

  /// IP Prefix in Classless Inter-Domain Routing format.
  final String? cidr,
  final String? createdAt,

  /// Whether Cloudflare is allowed to generate the LOA document on behalf of the prefix owner.
  final bool? delegateLoaCreation,

  /// Description of the prefix.
  final String? description,

  /// Identifier of an IP Prefix.
  final String? id,

  /// State of one kind of validation for an IP prefix.
  final String? irrValidationState,

  /// Identifier for the uploaded LOA document.
  final String? loaDocumentId,
  final String? modifiedAt,

  /// Whether advertisement of the prefix to the Internet may be dynamically enabled or disabled.
  final bool? onDemandEnabled,

  /// Whether advertisement status of the prefix is locked, meaning it cannot be changed.
  final bool? onDemandLocked,

  /// State of one kind of validation for an IP prefix.
  final String? ownershipValidationState,

  /// Token used to verify ownership of the prefix and, when applicable, its ASN. Use the same token for both checks. Refer to the [BYOIP onboarding guide](https://developers.cloudflare.com/byoip/get-started/) for verification instructions.
  final String? ownershipValidationToken,

  /// Identifier of an IP Prefix.
  final String? prefixId,

  /// State of one kind of validation for an IP prefix.
  final String? rpkiValidationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'advertised': ?advertised,
      'advertisedModifiedAt': ?advertisedModifiedAt,
      'approved': ?approved,
      'asn': ?asn,
      'asnOwnershipValidationState': ?asnOwnershipValidationState,
      'aspaValidationState': ?aspaValidationState,
      'cidr': ?cidr,
      'createdAt': ?createdAt,
      'delegateLoaCreation': ?delegateLoaCreation,
      'description': ?description,
      'id': ?id,
      'irrValidationState': ?irrValidationState,
      'loaDocumentId': ?loaDocumentId,
      'modifiedAt': ?modifiedAt,
      'onDemandEnabled': ?onDemandEnabled,
      'onDemandLocked': ?onDemandLocked,
      'ownershipValidationState': ?ownershipValidationState,
      'ownershipValidationToken': ?ownershipValidationToken,
      'prefixId': ?prefixId,
      'rpkiValidationState': ?rpkiValidationState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      advertised: pulumi.decodeOptional(map['advertised'], pulumi.decodeBool),
      advertisedModifiedAt: pulumi.decodeOptional(
        map['advertisedModifiedAt'],
        pulumi.decodeString,
      ),
      approved: pulumi.decodeOptional(map['approved'], pulumi.decodeString),
      asn: pulumi.decodeOptional(map['asn'], pulumi.decodeInt),
      asnOwnershipValidationState: pulumi.decodeOptional(
        map['asnOwnershipValidationState'],
        pulumi.decodeString,
      ),
      aspaValidationState: pulumi.decodeOptional(
        map['aspaValidationState'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeOptional(map['cidr'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      delegateLoaCreation: pulumi.decodeOptional(
        map['delegateLoaCreation'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      irrValidationState: pulumi.decodeOptional(
        map['irrValidationState'],
        pulumi.decodeString,
      ),
      loaDocumentId: pulumi.decodeOptional(
        map['loaDocumentId'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      onDemandEnabled: pulumi.decodeOptional(
        map['onDemandEnabled'],
        pulumi.decodeBool,
      ),
      onDemandLocked: pulumi.decodeOptional(
        map['onDemandLocked'],
        pulumi.decodeBool,
      ),
      ownershipValidationState: pulumi.decodeOptional(
        map['ownershipValidationState'],
        pulumi.decodeString,
      ),
      ownershipValidationToken: pulumi.decodeOptional(
        map['ownershipValidationToken'],
        pulumi.decodeString,
      ),
      prefixId: pulumi.decodeOptional(map['prefixId'], pulumi.decodeString),
      rpkiValidationState: pulumi.decodeOptional(
        map['rpkiValidationState'],
        pulumi.decodeString,
      ),
    );
  }
}

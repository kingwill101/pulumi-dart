// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetByoIpPrefixesResult({
  /// Identifier of a Cloudflare account.
  required final pulumi.Input<String> accountId,

  /// Prefix advertisement status to the Internet. This field is only not 'null' if on demand is enabled.
  required final pulumi.Input<bool> advertised,

  /// Last time the advertisement status was changed. This field is only not 'null' if on demand is enabled.
  required final pulumi.Input<String> advertisedModifiedAt,

  /// Approval state of the prefix (P = pending, V = approved). Approval does not advertise the prefix or activate traffic.
  required final pulumi.Input<String> approved,

  /// Autonomous System Number (ASN) the prefix will be advertised under. Use 13335 for Cloudflare's ASN, or your own ASN as an integer without the AS prefix. The IRR route and RPKI ROA must authorize this ASN.
  required final pulumi.Input<int> asn,

  /// State of ASN ownership validation for a customer-owned Autonomous System Number (ASN). Returned when an ASN ownership validation result exists. Omitted when validation does not apply, such as for Cloudflare-owned ASNs. Verification is reused for prefixes with the same account and ASN. Refer to [ASN ownership validation states](https://developers.cloudflare.com/byoip/troubleshooting/prefix-validation/#asn-ownership-validation) for state meanings and resolutions.
  /// Available values: "pending", "valid", "missing", "invalid".
  required final pulumi.Input<String> asnOwnershipValidationState,

  /// State of Autonomous System Provider Authorization (ASPA) validation for a customer-owned ASN. Returned when an ASPA validation result exists. Publishing an ASPA is optional. A published ASPA must authorize AS13335 as a provider. An invalid result blocks approval. If omitted, no ASPA validation result is available. Omission does not indicate successful validation or confirm that no ASPA exists. Refer to [ASPA validation states](https://developers.cloudflare.com/byoip/troubleshooting/prefix-validation/#aspa-validation) for state meanings and resolutions, and [ASPA authorization](https://developers.cloudflare.com/byoip/concepts/route-filtering-rpki/#aspa-authorization) for publication guidance.
  /// Available values: "pending", "valid", "invalid".
  required final pulumi.Input<String> aspaValidationState,

  /// IP Prefix in Classless Inter-Domain Routing format.
  required final pulumi.Input<String> cidr,
  required final pulumi.Input<String> createdAt,

  /// Whether Cloudflare is allowed to generate the LOA document on behalf of the prefix owner.
  required final pulumi.Input<bool> delegateLoaCreation,

  /// Description of the prefix.
  required final pulumi.Input<String> description,

  /// Identifier of an IP Prefix.
  required final pulumi.Input<String> id,

  /// State of one kind of validation for an IP prefix.
  required final pulumi.Input<String> irrValidationState,

  /// Identifier for the uploaded LOA document.
  required final pulumi.Input<String> loaDocumentId,
  required final pulumi.Input<String> modifiedAt,

  /// Whether advertisement of the prefix to the Internet may be dynamically enabled or disabled.
  required final pulumi.Input<bool> onDemandEnabled,

  /// Whether advertisement status of the prefix is locked, meaning it cannot be changed.
  required final pulumi.Input<bool> onDemandLocked,

  /// State of one kind of validation for an IP prefix.
  required final pulumi.Input<String> ownershipValidationState,

  /// Token used to verify ownership of the prefix and, when applicable, its ASN. Use the same token for both checks. Refer to the [BYOIP onboarding guide](https://developers.cloudflare.com/byoip/get-started/) for verification instructions.
  required final pulumi.Input<String> ownershipValidationToken,

  /// State of one kind of validation for an IP prefix.
  required final pulumi.Input<String> rpkiValidationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'advertised': advertised,
      'advertisedModifiedAt': advertisedModifiedAt,
      'approved': approved,
      'asn': asn,
      'asnOwnershipValidationState': asnOwnershipValidationState,
      'aspaValidationState': aspaValidationState,
      'cidr': cidr,
      'createdAt': createdAt,
      'delegateLoaCreation': delegateLoaCreation,
      'description': description,
      'id': id,
      'irrValidationState': irrValidationState,
      'loaDocumentId': loaDocumentId,
      'modifiedAt': modifiedAt,
      'onDemandEnabled': onDemandEnabled,
      'onDemandLocked': onDemandLocked,
      'ownershipValidationState': ownershipValidationState,
      'ownershipValidationToken': ownershipValidationToken,
      'rpkiValidationState': rpkiValidationState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      advertised: pulumi.decodeInput(map['advertised'], pulumi.decodeBool),
      advertisedModifiedAt: pulumi.decodeInput(
        map['advertisedModifiedAt'],
        pulumi.decodeString,
      ),
      approved: pulumi.decodeInput(map['approved'], pulumi.decodeString),
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      asnOwnershipValidationState: pulumi.decodeInput(
        map['asnOwnershipValidationState'],
        pulumi.decodeString,
      ),
      aspaValidationState: pulumi.decodeInput(
        map['aspaValidationState'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      delegateLoaCreation: pulumi.decodeInput(
        map['delegateLoaCreation'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      irrValidationState: pulumi.decodeInput(
        map['irrValidationState'],
        pulumi.decodeString,
      ),
      loaDocumentId: pulumi.decodeInput(
        map['loaDocumentId'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      onDemandEnabled: pulumi.decodeInput(
        map['onDemandEnabled'],
        pulumi.decodeBool,
      ),
      onDemandLocked: pulumi.decodeInput(
        map['onDemandLocked'],
        pulumi.decodeBool,
      ),
      ownershipValidationState: pulumi.decodeInput(
        map['ownershipValidationState'],
        pulumi.decodeString,
      ),
      ownershipValidationToken: pulumi.decodeInput(
        map['ownershipValidationToken'],
        pulumi.decodeString,
      ),
      rpkiValidationState: pulumi.decodeInput(
        map['rpkiValidationState'],
        pulumi.decodeString,
      ),
    );
  }
}

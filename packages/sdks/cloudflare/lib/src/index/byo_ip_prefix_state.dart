// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ByoIpPrefix resources.
class const ByoIpPrefixState({
  /// Identifier of a Cloudflare account.
  final pulumi.Input<String?>? accountId,

  /// Prefix advertisement status to the Internet. This field is only not 'null' if on demand is enabled.
  final pulumi.Input<bool?>? advertised,

  /// Last time the advertisement status was changed. This field is only not 'null' if on demand is enabled.
  final pulumi.Input<String?>? advertisedModifiedAt,

  /// Approval state of the prefix (P = pending, V = approved). Approval does not advertise the prefix or activate traffic.
  final pulumi.Input<String?>? approved,

  /// Autonomous System Number (ASN) the prefix will be advertised under. Use 13335 for Cloudflare's ASN, or your own ASN as an integer without the AS prefix. The IRR route and RPKI ROA must authorize this ASN.
  final pulumi.Input<int?>? asn,

  /// State of ASN ownership validation for a customer-owned Autonomous System Number (ASN). Returned when an ASN ownership validation result exists. Omitted when validation does not apply, such as for Cloudflare-owned ASNs. Verification is reused for prefixes with the same account and ASN. Refer to [ASN ownership validation states](https://developers.cloudflare.com/byoip/troubleshooting/prefix-validation/#asn-ownership-validation) for state meanings and resolutions.
  /// Available values: "pending", "valid", "missing", "invalid".
  final pulumi.Input<String?>? asnOwnershipValidationState,

  /// State of Autonomous System Provider Authorization (ASPA) validation for a customer-owned ASN. Returned when an ASPA validation result exists. Publishing an ASPA is optional. A published ASPA must authorize AS13335 as a provider. An invalid result blocks approval. If omitted, no ASPA validation result is available. Omission does not indicate successful validation or confirm that no ASPA exists. Refer to [ASPA validation states](https://developers.cloudflare.com/byoip/troubleshooting/prefix-validation/#aspa-validation) for state meanings and resolutions, and [ASPA authorization](https://developers.cloudflare.com/byoip/concepts/route-filtering-rpki/#aspa-authorization) for publication guidance.
  /// Available values: "pending", "valid", "invalid".
  final pulumi.Input<String?>? aspaValidationState,

  /// IP Prefix in Classless Inter-Domain Routing format.
  final pulumi.Input<String?>? cidr,
  final pulumi.Input<String?>? createdAt,

  /// Whether Cloudflare is allowed to generate the LOA document on behalf of the prefix owner.
  final pulumi.Input<bool?>? delegateLoaCreation,

  /// Description of the prefix.
  final pulumi.Input<String?>? description,

  /// State of one kind of validation for an IP prefix.
  final pulumi.Input<String?>? irrValidationState,

  /// Identifier for the uploaded LOA document.
  final pulumi.Input<String?>? loaDocumentId,
  final pulumi.Input<String?>? modifiedAt,

  /// Whether advertisement of the prefix to the Internet may be dynamically enabled or disabled.
  final pulumi.Input<bool?>? onDemandEnabled,

  /// Whether advertisement status of the prefix is locked, meaning it cannot be changed.
  final pulumi.Input<bool?>? onDemandLocked,

  /// State of one kind of validation for an IP prefix.
  final pulumi.Input<String?>? ownershipValidationState,

  /// Token used to verify ownership of the prefix and, when applicable, its ASN. Use the same token for both checks. Refer to the [BYOIP onboarding guide](https://developers.cloudflare.com/byoip/get-started/) for verification instructions.
  final pulumi.Input<String?>? ownershipValidationToken,

  /// State of one kind of validation for an IP prefix.
  final pulumi.Input<String?>? rpkiValidationState,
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
      'irrValidationState': ?irrValidationState,
      'loaDocumentId': ?loaDocumentId,
      'modifiedAt': ?modifiedAt,
      'onDemandEnabled': ?onDemandEnabled,
      'onDemandLocked': ?onDemandLocked,
      'ownershipValidationState': ?ownershipValidationState,
      'ownershipValidationToken': ?ownershipValidationToken,
      'rpkiValidationState': ?rpkiValidationState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      advertised: pulumi.decodeOptionalInput(
        map['advertised'],
        pulumi.decodeBool,
      ),
      advertisedModifiedAt: pulumi.decodeOptionalInput(
        map['advertisedModifiedAt'],
        pulumi.decodeString,
      ),
      approved: pulumi.decodeOptionalInput(
        map['approved'],
        pulumi.decodeString,
      ),
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      asnOwnershipValidationState: pulumi.decodeOptionalInput(
        map['asnOwnershipValidationState'],
        pulumi.decodeString,
      ),
      aspaValidationState: pulumi.decodeOptionalInput(
        map['aspaValidationState'],
        pulumi.decodeString,
      ),
      cidr: pulumi.decodeOptionalInput(map['cidr'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      delegateLoaCreation: pulumi.decodeOptionalInput(
        map['delegateLoaCreation'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      irrValidationState: pulumi.decodeOptionalInput(
        map['irrValidationState'],
        pulumi.decodeString,
      ),
      loaDocumentId: pulumi.decodeOptionalInput(
        map['loaDocumentId'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      onDemandEnabled: pulumi.decodeOptionalInput(
        map['onDemandEnabled'],
        pulumi.decodeBool,
      ),
      onDemandLocked: pulumi.decodeOptionalInput(
        map['onDemandLocked'],
        pulumi.decodeBool,
      ),
      ownershipValidationState: pulumi.decodeOptionalInput(
        map['ownershipValidationState'],
        pulumi.decodeString,
      ),
      ownershipValidationToken: pulumi.decodeOptionalInput(
        map['ownershipValidationToken'],
        pulumi.decodeString,
      ),
      rpkiValidationState: pulumi.decodeOptionalInput(
        map['rpkiValidationState'],
        pulumi.decodeString,
      ),
    );
  }
}

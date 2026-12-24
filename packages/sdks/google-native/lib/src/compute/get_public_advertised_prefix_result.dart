// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_advertised_prefix_public_delegated_prefix_response.dart';

/// Result data returned by getPublicAdvertisedPrefix.
class const GetPublicAdvertisedPrefixResult({
  /// The version of BYOIP API.
  final String? byoipApiVersion,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// The address to be used for reverse DNS verification.
  final String? dnsVerificationIp,

  /// Fingerprint of this resource. A hash of the contents stored in this object. This field is used in optimistic locking. This field will be ignored when inserting a new PublicAdvertisedPrefix. An up-to-date fingerprint must be provided in order to update the PublicAdvertisedPrefix, otherwise the request will fail with error 412 conditionNotMet. To see the latest fingerprint, make a get() request to retrieve a PublicAdvertisedPrefix.
  final String? fingerprint,

  /// The address range, in CIDR format, represented by this public advertised prefix.
  final String? ipCidrRange,

  /// Type of the resource. Always compute#publicAdvertisedPrefix for public advertised prefixes.
  final String? kind,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// Specifies how child public delegated prefix will be scoped. It could be one of following values: - `REGIONAL`: The public delegated prefix is regional only. The provisioning will take a few minutes. - `GLOBAL`: The public delegated prefix is global only. The provisioning will take ~4 weeks. - `GLOBAL_AND_REGIONAL` [output only]: The public delegated prefixes is BYOIP V1 legacy prefix. This is output only value and no longer supported in BYOIP V2.
  final String? pdpScope,

  /// The list of public delegated prefixes that exist for this public advertised prefix.
  final List<PublicAdvertisedPrefixPublicDelegatedPrefixResponse>?
  publicDelegatedPrefixs,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL with id for the resource.
  final String? selfLinkWithId,

  /// The shared secret to be used for reverse DNS verification.
  final String? sharedSecret,

  /// The status of the public advertised prefix. Possible values include: - `INITIAL`: RPKI validation is complete. - `PTR_CONFIGURED`: User has configured the PTR. - `VALIDATED`: Reverse DNS lookup is successful. - `REVERSE_DNS_LOOKUP_FAILED`: Reverse DNS lookup failed. - `PREFIX_CONFIGURATION_IN_PROGRESS`: The prefix is being configured. - `PREFIX_CONFIGURATION_COMPLETE`: The prefix is fully configured. - `PREFIX_REMOVAL_IN_PROGRESS`: The prefix is being removed.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'byoipApiVersion': ?byoipApiVersion,
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'dnsVerificationIp': ?dnsVerificationIp,
      'fingerprint': ?fingerprint,
      'ipCidrRange': ?ipCidrRange,
      'kind': ?kind,
      'name': ?name,
      'pdpScope': ?pdpScope,
      'publicDelegatedPrefixs': ?switch (publicDelegatedPrefixs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PublicAdvertisedPrefixPublicDelegatedPrefixResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'sharedSecret': ?sharedSecret,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byoipApiVersion: pulumi.decodeOptional(
        map['byoipApiVersion'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsVerificationIp: pulumi.decodeOptional(
        map['dnsVerificationIp'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      ipCidrRange: pulumi.decodeOptional(
        map['ipCidrRange'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pdpScope: pulumi.decodeOptional(map['pdpScope'], pulumi.decodeString),
      publicDelegatedPrefixs: pulumi.decodeOptional(
        map['publicDelegatedPrefixs'],
        (value) => pulumi.decodeObjectList(
          value,
          PublicAdvertisedPrefixPublicDelegatedPrefixResponse.fromMap,
        ),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      sharedSecret: pulumi.decodeOptional(
        map['sharedSecret'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PublicDelegatedPrefixPublicDelegatedSubPrefix({
  /// The allocatable prefix length supported by this public delegated prefix. This field is optional and cannot be set for prefixes in DELEGATION mode. It cannot be set for IPv4 prefixes either, and it always defaults to 32.
  final pulumi.Input<int?>? allocatablePrefixLength,

  /// Name of the project scoping this PublicDelegatedSubPrefix.
  final pulumi.Input<String?>? delegateeProject,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Whether this PublicDelegatedSubPrefix supports enhanced IPv4 allocations.
  /// Applicable for IPv4 sub-PDPs only.
  final pulumi.Input<bool?>? enableEnhancedIpv4Allocation,

  /// The IP address range, in CIDR format, represented by this public delegated prefix.
  final pulumi.Input<String?>? ipCidrRange,

  /// (Output)
  /// The internet access type for IPv6 Public Delegated Prefixes. Inherited
  /// from parent prefix and can be one of following:
  /// * EXTERNAL: The prefix will be announced to the internet. All children
  /// PDPs will have access type as EXTERNAL.
  /// * INTERNAL: The prefix won’t be announced to the internet. Prefix will
  /// be used privately within Google Cloud. All children PDPs will have
  /// access type as INTERNAL.
  final pulumi.Input<String?>? ipv6AccessType,

  /// Whether the sub prefix is delegated for address creation.
  final pulumi.Input<bool?>? isAddress,

  /// Specifies the mode of this IPv6 PDP. MODE must be one of:
  /// * DELEGATION
  /// * EXTERNAL_IPV6_FORWARDING_RULE_CREATION
  /// * EXTERNAL_IPV6_SUBNETWORK_CREATION
  /// * INTERNAL_IPV6_SUBNETWORK_CREATION
  /// Possible values are: `DELEGATION`, `EXTERNAL_IPV6_FORWARDING_RULE_CREATION`, `EXTERNAL_IPV6_SUBNETWORK_CREATION`, `INTERNAL_IPV6_SUBNETWORK_CREATION`.
  final pulumi.Input<String?>? mode,

  /// Name of the resource. The name must be 1-63 characters long, and
  /// comply with RFC1035. Specifically, the name must be 1-63 characters
  /// long and match the regular expression `a-z?`
  /// which means the first character must be a lowercase letter, and all
  /// following characters must be a dash, lowercase letter, or digit,
  /// except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// A region where the prefix will reside.
  final pulumi.Input<String?>? region,

  /// The status of the sub public delegated prefix.
  /// Possible values are: `INITIALIZING`, `READY_TO_ANNOUNCE`, `ANNOUNCED`, `DELETING`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatablePrefixLength': ?allocatablePrefixLength,
      'delegateeProject': ?delegateeProject,
      'description': ?description,
      'enableEnhancedIpv4Allocation': ?enableEnhancedIpv4Allocation,
      'ipCidrRange': ?ipCidrRange,
      'ipv6AccessType': ?ipv6AccessType,
      'isAddress': ?isAddress,
      'mode': ?mode,
      'name': ?name,
      'region': ?region,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatablePrefixLength: pulumi.decodeOptionalInput(
        map['allocatablePrefixLength'],
        pulumi.decodeInt,
      ),
      delegateeProject: pulumi.decodeOptionalInput(
        map['delegateeProject'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableEnhancedIpv4Allocation: pulumi.decodeOptionalInput(
        map['enableEnhancedIpv4Allocation'],
        pulumi.decodeBool,
      ),
      ipCidrRange: pulumi.decodeOptionalInput(
        map['ipCidrRange'],
        pulumi.decodeString,
      ),
      ipv6AccessType: pulumi.decodeOptionalInput(
        map['ipv6AccessType'],
        pulumi.decodeString,
      ),
      isAddress: pulumi.decodeOptionalInput(
        map['isAddress'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}

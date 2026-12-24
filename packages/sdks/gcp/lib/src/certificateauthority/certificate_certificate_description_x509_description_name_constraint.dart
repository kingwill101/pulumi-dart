// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificateDescriptionX509DescriptionNameConstraint({
  /// Indicates whether or not the name constraints are marked critical.
  final pulumi.Input<bool?>? critical,

  /// Contains excluded DNS names. Any DNS name that can be
  /// constructed by simply adding zero or more labels to
  /// the left-hand side of the name satisfies the name constraint.
  /// For example, `example.com`, `www.example.com`, `www.sub.example.com`
  /// would satisfy `example.com` while `example1.com` does not.
  final pulumi.Input<List<String>?>? excludedDnsNames,

  /// Contains the excluded email addresses. The value can be a particular
  /// email address, a hostname to indicate all email addresses on that host or
  /// a domain with a leading period (e.g. `.example.com`) to indicate
  /// all email addresses in that domain.
  final pulumi.Input<List<String>?>? excludedEmailAddresses,

  /// Contains the excluded IP ranges. For IPv4 addresses, the ranges
  /// are expressed using CIDR notation as specified in RFC 4632.
  /// For IPv6 addresses, the ranges are expressed in similar encoding as IPv4
  /// addresses.
  final pulumi.Input<List<String>?>? excludedIpRanges,

  /// Contains the excluded URIs that apply to the host part of the name.
  /// The value can be a hostname or a domain with a
  /// leading period (like `.example.com`)
  final pulumi.Input<List<String>?>? excludedUris,

  /// Contains permitted DNS names. Any DNS name that can be
  /// constructed by simply adding zero or more labels to
  /// the left-hand side of the name satisfies the name constraint.
  /// For example, `example.com`, `www.example.com`, `www.sub.example.com`
  /// would satisfy `example.com` while `example1.com` does not.
  final pulumi.Input<List<String>?>? permittedDnsNames,

  /// Contains the permitted email addresses. The value can be a particular
  /// email address, a hostname to indicate all email addresses on that host or
  /// a domain with a leading period (e.g. `.example.com`) to indicate
  /// all email addresses in that domain.
  final pulumi.Input<List<String>?>? permittedEmailAddresses,

  /// Contains the permitted IP ranges. For IPv4 addresses, the ranges
  /// are expressed using CIDR notation as specified in RFC 4632.
  /// For IPv6 addresses, the ranges are expressed in similar encoding as IPv4
  /// addresses.
  final pulumi.Input<List<String>?>? permittedIpRanges,

  /// Contains the permitted URIs that apply to the host part of the name.
  /// The value can be a hostname or a domain with a
  /// leading period (like `.example.com`)
  final pulumi.Input<List<String>?>? permittedUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'critical': ?critical,
      'excludedDnsNames': ?excludedDnsNames,
      'excludedEmailAddresses': ?excludedEmailAddresses,
      'excludedIpRanges': ?excludedIpRanges,
      'excludedUris': ?excludedUris,
      'permittedDnsNames': ?permittedDnsNames,
      'permittedEmailAddresses': ?permittedEmailAddresses,
      'permittedIpRanges': ?permittedIpRanges,
      'permittedUris': ?permittedUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      critical: pulumi.decodeOptionalInput(map['critical'], pulumi.decodeBool),
      excludedDnsNames: pulumi.decodeOptionalInput(
        map['excludedDnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedEmailAddresses: pulumi.decodeOptionalInput(
        map['excludedEmailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedIpRanges: pulumi.decodeOptionalInput(
        map['excludedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedUris: pulumi.decodeOptionalInput(
        map['excludedUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permittedDnsNames: pulumi.decodeOptionalInput(
        map['permittedDnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permittedEmailAddresses: pulumi.decodeOptionalInput(
        map['permittedEmailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permittedIpRanges: pulumi.decodeOptionalInput(
        map['permittedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permittedUris: pulumi.decodeOptionalInput(
        map['permittedUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

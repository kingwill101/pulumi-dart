// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAuthorityConfigSubjectConfigSubjectAltName({
  /// Contains only valid, fully-qualified host names.
  required final pulumi.Input<List<String>> dnsNames,

  /// Contains only valid RFC 2822 E-mail addresses.
  required final pulumi.Input<List<String>> emailAddresses,

  /// Contains only valid 32-bit IPv4 addresses or RFC 4291 IPv6 addresses.
  required final pulumi.Input<List<String>> ipAddresses,

  /// Contains only valid RFC 3986 URIs.
  required final pulumi.Input<List<String>> uris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsNames': dnsNames,
      'emailAddresses': emailAddresses,
      'ipAddresses': ipAddresses,
      'uris': uris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsNames: pulumi.decodeInput(
        map['dnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailAddresses: pulumi.decodeInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uris: pulumi.decodeInput(
        map['uris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

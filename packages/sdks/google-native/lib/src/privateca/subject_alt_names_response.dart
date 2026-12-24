// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'x509_extension_response.dart';

/// SubjectAltNames corresponds to a more modern way of listing what the asserted identity is in a certificate (i.e., compared to the "common name" in the distinguished name).
class const SubjectAltNamesResponse({
  /// Contains additional subject alternative name values. For each custom_san, the `value` field must contain an ASN.1 encoded UTF8String.
  required final pulumi.Input<List<X509ExtensionResponse>> customSans,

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
      'customSans':
          pulumi.Input.mapInputValue<
            List<X509ExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            customSans,
            (value) =>
                pulumi.Input.encodeList<
                  X509ExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsNames': dnsNames,
      'emailAddresses': emailAddresses,
      'ipAddresses': ipAddresses,
      'uris': uris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSans: pulumi.decodeInput(
        map['customSans'],
        (value) =>
            pulumi.decodeObjectList(value, X509ExtensionResponse.fromMap),
      ),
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

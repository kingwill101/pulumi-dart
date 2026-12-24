// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_certificate_get_certificate_args_doc}
/// Arguments for getCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_get_certificate_get_certificate_args_doc}
class const GetCertificateArgs({
  /// The content of the certificate in [PEM (RFC 1421)](https://datatracker.ietf.org/doc/html/rfc1421) format. Cannot be used with `url`.
  final pulumi.Input<String?>? content,

  /// The URL of the website to get the certificates from. Cannot be used with `content`.
  final pulumi.Input<String?>? url,

  /// Whether to verify the certificate chain while parsing it or not (default: `true`). Cannot be used with `content`.
  final pulumi.Input<bool?>? verifyChain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'url': ?url,
      'verifyChain': ?verifyChain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      verifyChain: pulumi.decodeOptionalInput(
        map['verifyChain'],
        pulumi.decodeBool,
      ),
    );
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Client certificate mode for mTLS authentication. Ignore indicates server drops client certificate on forwarding. Accept indicates server forwards client certificate but does not require a client certificate. Require indicates server requires a client certificate.
enum IngressClientCertificateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIgnore("ignore"),
  valueAccept("accept"),
  valueRequire("require");

  static IngressClientCertificateMode fromValue(String value) =>
      switch (value) {
        "ignore" => .valueIgnore,
        "accept" => .valueAccept,
        "require" => .valueRequire,
        _ => throw ArgumentError(
          'Unknown IngressClientCertificateMode value: $value',
        ),
      };
}

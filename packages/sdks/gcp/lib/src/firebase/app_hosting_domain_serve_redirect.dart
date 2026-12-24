// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppHostingDomainServeRedirect({
  /// The status code to use in a redirect response. Must be a valid HTTP 3XX
  /// status code. Defaults to 302 if not present.
  final pulumi.Input<String?>? status,

  /// The URI of the redirect's intended destination. This URI will be
  /// prepended to the original request path. URI without a scheme are
  /// assumed to be HTTPS.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}

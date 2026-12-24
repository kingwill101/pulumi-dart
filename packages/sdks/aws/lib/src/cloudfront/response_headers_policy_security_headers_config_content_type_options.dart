// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResponseHeadersPolicySecurityHeadersConfigContentTypeOptions({
  /// Whether CloudFront overrides the `X-Content-Type-Options` HTTP response header received from the origin with the one specified in this response headers policy.
  required final pulumi.Input<bool> override,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'override': override};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      override: pulumi.decodeInput(map['override'], pulumi.decodeBool),
    );
  }
}

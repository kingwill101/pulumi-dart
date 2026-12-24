// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResponseHeadersPolicyCustomHeadersConfigItem({
  /// The HTTP header name.
  required final pulumi.Input<String> header,

  /// Whether CloudFront overrides the X-XSS-Protection HTTP response header received from the origin with the one specified in this response headers policy.
  required final pulumi.Input<bool> override,

  /// Value for the HTTP response header.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header': header,
      'override': override,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeInput(map['header'], pulumi.decodeString),
      override: pulumi.decodeInput(map['override'], pulumi.decodeBool),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerlessInferenceEndpointResponse({
  /// Specifies any required headers to target this serverless endpoint.
  required final pulumi.Input<Map<String, String>> headers,

  /// [Required] The inference uri to target when making requests against the Serverless Endpoint.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'headers': headers, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}

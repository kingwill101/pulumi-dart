// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiGatewaysResultOtel({
  required final pulumi.Input<String> authorization,

  /// Available values: "json", "protobuf".
  required final pulumi.Input<String> contentType,
  required final pulumi.Input<Map<String, String>> headers,
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorization': authorization,
      'contentType': contentType,
      'headers': headers,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeInput(
        map['authorization'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceProtocols({
  final pulumi.Input<bool?>? enableHttp2,

  /// Should HTTP/2 be supported by the API Management Service? Defaults to `false`.
  final pulumi.Input<bool?>? http2Enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableHttp2': ?enableHttp2,
      'http2Enabled': ?http2Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableHttp2: pulumi.decodeOptionalInput(
        map['enableHttp2'],
        pulumi.decodeBool,
      ),
      http2Enabled: pulumi.decodeOptionalInput(
        map['http2Enabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

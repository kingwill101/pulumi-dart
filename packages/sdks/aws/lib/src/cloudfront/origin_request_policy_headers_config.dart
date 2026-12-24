// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_request_policy_headers_config_headers.dart';

class const OriginRequestPolicyHeadersConfig({
  final pulumi.Input<String?>? headerBehavior,
  final pulumi.Input<OriginRequestPolicyHeadersConfigHeaders?>? headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerBehavior': ?headerBehavior,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            OriginRequestPolicyHeadersConfigHeaders,
            Map<String, dynamic>
          >(headers, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerBehavior: pulumi.decodeOptionalInput(
        map['headerBehavior'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalObjectInput(
        map['headers'],
        OriginRequestPolicyHeadersConfigHeaders.fromMap,
      ),
    );
  }
}

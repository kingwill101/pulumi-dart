// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointModelSkuRateLimitRulePatternPropertiesResponse({
  final pulumi.Input<String?>? method,
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'method': ?method, 'path': ?path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}

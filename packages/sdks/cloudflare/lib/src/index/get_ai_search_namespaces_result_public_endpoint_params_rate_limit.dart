// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchNamespacesResultPublicEndpointParamsRateLimit({
  required final pulumi.Input<int> periodMs,
  required final pulumi.Input<int> requests,

  /// Available values: "fixed", "sliding".
  required final pulumi.Input<String> technique,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'periodMs': periodMs,
      'requests': requests,
      'technique': technique,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      periodMs: pulumi.decodeInput(map['periodMs'], pulumi.decodeInt),
      requests: pulumi.decodeInput(map['requests'], pulumi.decodeInt),
      technique: pulumi.decodeInput(map['technique'], pulumi.decodeString),
    );
  }
}

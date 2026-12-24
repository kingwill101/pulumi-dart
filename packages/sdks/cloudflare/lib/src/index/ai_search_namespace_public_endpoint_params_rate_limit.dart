// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiSearchNamespacePublicEndpointParamsRateLimit({
  final pulumi.Input<int?>? periodMs,
  final pulumi.Input<int?>? requests,

  /// Available values: "fixed", "sliding".
  final pulumi.Input<String?>? technique,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'periodMs': ?periodMs,
      'requests': ?requests,
      'technique': ?technique,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      periodMs: pulumi.decodeOptionalInput(map['periodMs'], pulumi.decodeInt),
      requests: pulumi.decodeOptionalInput(map['requests'], pulumi.decodeInt),
      technique: pulumi.decodeOptionalInput(
        map['technique'],
        pulumi.decodeString,
      ),
    );
  }
}

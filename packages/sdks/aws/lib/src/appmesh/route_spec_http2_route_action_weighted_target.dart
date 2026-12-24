// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouteSpecHttp2RouteActionWeightedTarget({
  /// Port number to match from the request.
  final pulumi.Input<int?>? port,

  /// Virtual node to associate with the weighted target. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> virtualNode,

  /// Relative weight of the weighted target. An integer between 0 and 100.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'port': ?port,
      'virtualNode': virtualNode,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      virtualNode: pulumi.decodeInput(map['virtualNode'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A match against a collection of headers.
class const GrpcRouteHeaderMatchResponseNetworkservicesV1beta1({
  /// The key of the header.
  required final pulumi.Input<String> key,

  /// Optional. Specifies how to match against the value of the header. If not specified, a default value of EXACT is used.
  required final pulumi.Input<String> type,

  /// The value of the header.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes header information for http route matching.
class const HttpRouteMatchHeader({
  /// Name of header to match in request.
  required final pulumi.Input<String> name,

  /// how to match header value
  final pulumi.Input<dynamic>? type,

  /// Value of header to match in request.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'type': ?type, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}

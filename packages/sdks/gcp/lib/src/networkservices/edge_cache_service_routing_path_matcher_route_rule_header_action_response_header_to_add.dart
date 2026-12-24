// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheServiceRoutingPathMatcherRouteRuleHeaderActionResponseHeaderToAdd({
  /// The name of the header to add.
  required final pulumi.Input<String> headerName,

  /// The value of the header to add.
  required final pulumi.Input<String> headerValue,

  /// Whether to replace all existing headers with the same name.
  final pulumi.Input<bool?>? replace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerName': headerName,
      'headerValue': headerValue,
      'replace': ?replace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      headerValue: pulumi.decodeInput(map['headerValue'], pulumi.decodeString),
      replace: pulumi.decodeOptionalInput(map['replace'], pulumi.decodeBool),
    );
  }
}

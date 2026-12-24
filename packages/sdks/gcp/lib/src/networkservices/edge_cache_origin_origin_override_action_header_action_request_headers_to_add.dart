// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheOriginOriginOverrideActionHeaderActionRequestHeadersToAdd({
  /// The name of the header to add.
  required final pulumi.Input<String> headerName,

  /// The value of the header to add.
  required final pulumi.Input<String> headerValue,

  /// Whether to replace all existing headers with the same name.
  /// By default, added header values are appended
  /// to the response or request headers with the
  /// same field names. The added values are
  /// separated by commas.
  /// To overwrite existing values, set `replace` to `true`.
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

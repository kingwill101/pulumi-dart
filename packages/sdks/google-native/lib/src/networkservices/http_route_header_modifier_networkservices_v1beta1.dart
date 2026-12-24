// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The specification for modifying HTTP header in HTTP request and HTTP response.
class const HttpRouteHeaderModifierNetworkservicesV1beta1({
  /// Add the headers with given map where key is the name of the header, value is the value of the header.
  final pulumi.Input<Map<String, String>?>? add,

  /// Remove headers (matching by header names) specified in the list.
  final pulumi.Input<List<String>?>? remove,

  /// Completely overwrite/replace the headers with given map where key is the name of the header, value is the value of the header.
  final pulumi.Input<Map<String, String>?>? set,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'add': ?add, 'remove': ?remove, 'set': ?set};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      add: pulumi.decodeOptionalInput(
        map['add'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      remove: pulumi.decodeOptionalInput(
        map['remove'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      set: pulumi.decodeOptionalInput(
        map['set'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

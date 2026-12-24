// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The specification for modifying HTTP header in HTTP request and HTTP response.
class const HttpRouteHeaderModifierResponseNetworkservicesV1beta1({
  /// Add the headers with given map where key is the name of the header, value is the value of the header.
  required final pulumi.Input<Map<String, String>> add,

  /// Remove headers (matching by header names) specified in the list.
  required final pulumi.Input<List<String>> remove,

  /// Completely overwrite/replace the headers with given map where key is the name of the header, value is the value of the header.
  required final pulumi.Input<Map<String, String>> set,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'add': add, 'remove': remove, 'set': set};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      add: pulumi.decodeInput(
        map['add'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      remove: pulumi.decodeInput(
        map['remove'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      set: pulumi.decodeInput(
        map['set'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

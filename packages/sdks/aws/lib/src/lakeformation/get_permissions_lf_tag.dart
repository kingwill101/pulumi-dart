// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPermissionsLfTag({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller.
  required final pulumi.Input<String> catalogId,

  /// Key-name for the tag.
  required final pulumi.Input<String> key,

  /// List of possible values an attribute can take.
  ///
  /// The following argument is optional:
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'key': key,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

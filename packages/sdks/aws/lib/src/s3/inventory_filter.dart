// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InventoryFilter({
  /// Prefix that an object must have to be included in the inventory results.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prefix': ?prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}

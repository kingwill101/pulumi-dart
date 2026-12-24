// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Sku.
class const Sku({
  /// The display name of the sku.
  final pulumi.Input<String?>? displayName,

  /// The sku family.
  final pulumi.Input<String?>? family,

  /// The sku name.
  required final pulumi.Input<dynamic> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'family': ?family,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], (value) => value),
    );
  }
}

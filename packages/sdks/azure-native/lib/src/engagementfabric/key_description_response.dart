// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The description of the EngagementFabric account key
class const KeyDescriptionResponse({
  /// The name of the key
  required final pulumi.Input<String> name,

  /// The rank of the key
  required final pulumi.Input<String> rank,

  /// The value of the key
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'rank': rank, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeInput(map['rank'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

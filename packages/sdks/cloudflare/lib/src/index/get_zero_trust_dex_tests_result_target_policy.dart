// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDexTestsResultTargetPolicy({
  /// Whether the DEX rule is the account default.
  required final pulumi.Input<bool> default_,

  /// The id of the DEX rule.
  required final pulumi.Input<String> id,

  /// The name of the DEX rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'default': default_, 'id': id, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeInput(map['default'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

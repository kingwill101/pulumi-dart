// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the VM Size.
class const SkuProfileVMSizeResponse({
  /// Specifies the name of the VM Size.
  final pulumi.Input<String?>? name,

  /// Specifies the rank (a.k.a priority) associated with the VM Size.
  final pulumi.Input<int?>? rank,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'rank': ?rank};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeOptionalInput(map['rank'], pulumi.decodeInt),
    );
  }
}

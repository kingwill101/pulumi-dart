// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerUlimit({
  /// The hard limit
  required final pulumi.Input<int> hard,

  /// The name of the ulimit
  required final pulumi.Input<String> name,

  /// The soft limit
  required final pulumi.Input<int> soft,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hard': hard, 'name': name, 'soft': soft};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hard: pulumi.decodeInput(map['hard'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      soft: pulumi.decodeInput(map['soft'], pulumi.decodeInt),
    );
  }
}

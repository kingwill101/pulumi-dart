// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EvictionRequestPodReference contains enough information to locate the referenced pod inside the same namespace.
class const EvictionRequestPodReference({
  /// name of the target. This field is required.
  required final pulumi.Input<String> name,

  /// uid of the target. It can be found in .metadata.uid of the target and is a lowercase UUID in 8-4-4-4-12 format. This field is required.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'uid': uid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}

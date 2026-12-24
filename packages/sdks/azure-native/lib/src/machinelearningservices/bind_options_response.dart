// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BindOptionsResponse({
  /// Indicate whether to create host path.
  final pulumi.Input<bool?>? createHostPath,

  /// Type of Bind Option
  final pulumi.Input<String?>? propagation,

  /// Mention the selinux options.
  final pulumi.Input<String?>? selinux,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createHostPath': ?createHostPath,
      'propagation': ?propagation,
      'selinux': ?selinux,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createHostPath: pulumi.decodeOptionalInput(
        map['createHostPath'],
        pulumi.decodeBool,
      ),
      propagation: pulumi.decodeOptionalInput(
        map['propagation'],
        pulumi.decodeString,
      ),
      selinux: pulumi.decodeOptionalInput(map['selinux'], pulumi.decodeString),
    );
  }
}

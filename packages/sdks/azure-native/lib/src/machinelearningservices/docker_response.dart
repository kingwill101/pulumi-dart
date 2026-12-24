// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DockerResponse({
  /// Indicate whether container shall run in privileged or non-privileged mode.
  final pulumi.Input<bool?>? privileged,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privileged': ?privileged};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privileged: pulumi.decodeOptionalInput(
        map['privileged'],
        pulumi.decodeBool,
      ),
    );
  }
}

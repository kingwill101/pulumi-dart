// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerMountBindOptions({
  /// A propagation mode with the value.
  final pulumi.Input<String?>? propagation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'propagation': ?propagation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propagation: pulumi.decodeOptionalInput(
        map['propagation'],
        pulumi.decodeString,
      ),
    );
  }
}

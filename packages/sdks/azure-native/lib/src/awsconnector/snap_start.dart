// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of SnapStart
class const SnapStart({
  /// Set ``ApplyOn`` to ``PublishedVersions`` to create a snapshot of the initialized execution environment when you publish a function version.
  final pulumi.Input<dynamic>? applyOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'applyOn': ?applyOn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyOn: pulumi.decodeOptionalInput(map['applyOn'], (value) => value),
    );
  }
}

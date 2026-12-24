// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sticky Sessions for Single Revision Mode
class const IngressResponseStickySessions({
  /// Sticky Session Affinity
  final pulumi.Input<String?>? affinity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'affinity': ?affinity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinity: pulumi.decodeOptionalInput(
        map['affinity'],
        pulumi.decodeString,
      ),
    );
  }
}

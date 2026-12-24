// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthorizationActionMappingResponse({
  /// The desired action name.
  final pulumi.Input<String?>? desired,

  /// The original action name.
  final pulumi.Input<String?>? original,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'desired': ?desired, 'original': ?original};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desired: pulumi.decodeOptionalInput(map['desired'], pulumi.decodeString),
      original: pulumi.decodeOptionalInput(
        map['original'],
        pulumi.decodeString,
      ),
    );
  }
}

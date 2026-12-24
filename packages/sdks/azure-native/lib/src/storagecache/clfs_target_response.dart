import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties pertaining to the ClfsTarget
class const ClfsTargetResponse({
  /// Resource ID of storage container.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'target': ?target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}

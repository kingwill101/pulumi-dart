// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HookPushOption({
  /// Trigger hook for matching branches only.
  /// Specified as glob pattern. If empty or *, events for all branches are
  /// reported. Examples: main, {main,release*}.
  /// See https://pkg.go.dev/github.com/gobwas/glob documentation.
  final pulumi.Input<String?>? branchFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'branchFilter': ?branchFilter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchFilter: pulumi.decodeOptionalInput(
        map['branchFilter'],
        pulumi.decodeString,
      ),
    );
  }
}

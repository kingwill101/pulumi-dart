// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GCPolicyMaxAge({
  /// Number of days before applying GC policy.
  final pulumi.Input<int?>? days,

  /// Duration before applying GC policy (ex. "8h"). This is required when `days` isn't set
  ///
  /// -----
  final pulumi.Input<String?>? duration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days, 'duration': ?duration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
    );
  }
}

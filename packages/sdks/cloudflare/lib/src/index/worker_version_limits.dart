// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerVersionLimits({
  /// CPU time limit in milliseconds.
  final pulumi.Input<int?>? cpuMs,

  /// Subrequest limit per request.
  final pulumi.Input<int?>? subrequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuMs': ?cpuMs, 'subrequests': ?subrequests};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuMs: pulumi.decodeOptionalInput(map['cpuMs'], pulumi.decodeInt),
      subrequests: pulumi.decodeOptionalInput(
        map['subrequests'],
        pulumi.decodeInt,
      ),
    );
  }
}

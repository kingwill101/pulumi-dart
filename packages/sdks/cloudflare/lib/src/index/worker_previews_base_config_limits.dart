// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerPreviewsBaseConfigLimits({
  /// The amount of CPU time this Worker can use in milliseconds.
  final pulumi.Input<int?>? cpuMs,

  /// The number of subrequests this Worker can make per request.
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

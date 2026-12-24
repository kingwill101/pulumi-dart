// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerVersionsResultLimits({
  /// CPU time limit in milliseconds.
  required final pulumi.Input<int> cpuMs,

  /// Subrequest limit per request.
  required final pulumi.Input<int> subrequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuMs': cpuMs, 'subrequests': subrequests};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuMs: pulumi.decodeInput(map['cpuMs'], pulumi.decodeInt),
      subrequests: pulumi.decodeInput(map['subrequests'], pulumi.decodeInt),
    );
  }
}

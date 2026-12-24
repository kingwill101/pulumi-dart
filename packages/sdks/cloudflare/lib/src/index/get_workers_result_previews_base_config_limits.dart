// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersResultPreviewsBaseConfigLimits({
  /// The amount of CPU time this Worker can use in milliseconds.
  required final pulumi.Input<int> cpuMs,

  /// The number of subrequests this Worker can make per request.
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

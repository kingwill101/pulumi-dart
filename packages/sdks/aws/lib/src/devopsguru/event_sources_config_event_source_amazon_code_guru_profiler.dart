// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventSourcesConfigEventSourceAmazonCodeGuruProfiler({
  /// Status of the CodeGuru Profiler integration. Valid values are `ENABLED` and `DISABLED`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(status: pulumi.decodeInput(map['status'], pulumi.decodeString));
  }
}

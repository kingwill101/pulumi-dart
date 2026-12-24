// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of RuntimePlatform
class const RuntimePlatformResponse({
  /// The CPU architecture. You can run your Linux tasks on an ARM-based platform by setting the value to ``ARM64``. This option is available for tasks that run on Linux Amazon EC2 instance or Linux containers on Fargate.
  final pulumi.Input<String?>? cpuArchitecture,

  /// The operating system.
  final pulumi.Input<String?>? operatingSystemFamily,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuArchitecture': ?cpuArchitecture,
      'operatingSystemFamily': ?operatingSystemFamily,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuArchitecture: pulumi.decodeOptionalInput(
        map['cpuArchitecture'],
        pulumi.decodeString,
      ),
      operatingSystemFamily: pulumi.decodeOptionalInput(
        map['operatingSystemFamily'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerRuntimePlatform({
  /// vCPU architecture. The default value is X86_64. Valid values are X86_64 and ARM64.
  required final pulumi.Input<String> cpuArchitecture,

  /// Operating system for the compute environment.
  required final pulumi.Input<String> operatingSystemFamily,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuArchitecture': cpuArchitecture,
      'operatingSystemFamily': operatingSystemFamily,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuArchitecture: pulumi.decodeInput(
        map['cpuArchitecture'],
        pulumi.decodeString,
      ),
      operatingSystemFamily: pulumi.decodeInput(
        map['operatingSystemFamily'],
        pulumi.decodeString,
      ),
    );
  }
}

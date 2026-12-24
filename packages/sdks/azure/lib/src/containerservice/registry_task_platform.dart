// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryTaskPlatform({
  /// The OS architecture. Possible values are `amd64`, `x86`, `386`, `arm` and `arm64`.
  final pulumi.Input<String?>? architecture,

  /// The operating system type required for the task. Possible values are `Windows` and `Linux`.
  required final pulumi.Input<String> os,

  /// The variant of the CPU. Possible values are `v6`, `v7`, `v8`.
  final pulumi.Input<String?>? variant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': ?architecture,
      'os': os,
      'variant': ?variant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      os: pulumi.decodeInput(map['os'], pulumi.decodeString),
      variant: pulumi.decodeOptionalInput(map['variant'], pulumi.decodeString),
    );
  }
}

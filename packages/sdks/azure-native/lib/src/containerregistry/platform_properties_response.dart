// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The platform properties against which the run has to happen.
class const PlatformPropertiesResponse({
  /// The OS architecture.
  final pulumi.Input<String?>? architecture,

  /// The operating system type required for the run.
  required final pulumi.Input<String> os,

  /// Variant of the CPU.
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

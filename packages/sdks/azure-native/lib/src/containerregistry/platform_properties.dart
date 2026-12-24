// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The platform properties against which the run has to happen.
class const PlatformProperties({
  /// The OS architecture.
  final pulumi.Input<dynamic>? architecture,

  /// The operating system type required for the run.
  required final pulumi.Input<dynamic> os,

  /// Variant of the CPU.
  final pulumi.Input<dynamic>? variant,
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
        (value) => value,
      ),
      os: pulumi.decodeInput(map['os'], (value) => value),
      variant: pulumi.decodeOptionalInput(map['variant'], (value) => value),
    );
  }
}

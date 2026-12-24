// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecPlacementPlatform({
  /// The architecture, e.g. `amd64`
  required final pulumi.Input<String> architecture,

  /// The operation system, e.g. `linux`
  required final pulumi.Input<String> os,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'architecture': architecture, 'os': os};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      os: pulumi.decodeInput(map['os'], pulumi.decodeString),
    );
  }
}

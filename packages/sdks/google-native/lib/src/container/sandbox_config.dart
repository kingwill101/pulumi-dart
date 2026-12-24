// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sandbox_config_type.dart';

/// SandboxConfig contains configurations of the sandbox to use for the node.
class const SandboxConfig({
  /// Type of the sandbox to use for the node.
  final pulumi.Input<SandboxConfigType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?pulumi.Input.mapOptionalInputValue<SandboxConfigType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        SandboxConfigType.fromValue,
      ),
    );
  }
}

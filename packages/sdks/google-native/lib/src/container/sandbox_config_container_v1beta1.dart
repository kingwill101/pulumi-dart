// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sandbox_config_type_container_v1beta1.dart';

/// SandboxConfig contains configurations of the sandbox to use for the node.
class const SandboxConfigContainerV1beta1({
  /// Type of the sandbox to use for the node (e.g. 'gvisor')
  final pulumi.Input<String?>? sandboxType,

  /// Type of the sandbox to use for the node.
  final pulumi.Input<SandboxConfigTypeContainerV1beta1?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sandboxType': ?sandboxType,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            SandboxConfigTypeContainerV1beta1,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sandboxType: pulumi.decodeOptionalInput(
        map['sandboxType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        SandboxConfigTypeContainerV1beta1.fromValue,
      ),
    );
  }
}

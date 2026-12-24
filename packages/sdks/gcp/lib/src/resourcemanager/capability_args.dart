// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resourcemanager_capability_capability_args_doc}
/// The set of arguments for Capability.
/// {@endtemplate}
/// {@macro pulumi_resourcemanager_capability_capability_args_doc}
class const CapabilityArgs({
  /// Capability name that should be updated on the folder.
  required final pulumi.Input<String> capabilityName,

  /// Folder on which Capability needs to be updated in the format folders/folder_id.
  required final pulumi.Input<String> parent,

  /// Capability Value.
  required final pulumi.Input<bool> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilityName': capabilityName,
      'parent': parent,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilityName: pulumi.decodeInput(
        map['capabilityName'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeBool),
    );
  }
}

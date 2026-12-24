// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskDefinitionMountPoint({
  final pulumi.Input<String?>? containerPath,
  final pulumi.Input<bool?>? readOnly,
  final pulumi.Input<String?>? sourceVolume,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': ?containerPath,
      'readOnly': ?readOnly,
      'sourceVolume': ?sourceVolume,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeOptionalInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      sourceVolume: pulumi.decodeOptionalInput(
        map['sourceVolume'],
        pulumi.decodeString,
      ),
    );
  }
}

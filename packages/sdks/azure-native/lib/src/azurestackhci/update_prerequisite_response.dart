// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// If update State is HasPrerequisite, this property contains an array of objects describing prerequisite updates before installing this update. Otherwise, it is empty.
class const UpdatePrerequisiteResponse({
  /// Friendly name of the prerequisite.
  final pulumi.Input<String?>? packageName,

  /// Updatable component type.
  final pulumi.Input<String?>? updateType,

  /// Version of the prerequisite.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'packageName': ?packageName,
      'updateType': ?updateType,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      updateType: pulumi.decodeOptionalInput(
        map['updateType'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}

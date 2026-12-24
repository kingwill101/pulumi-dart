// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_storage_profile.dart';

/// WebApplication directory structure.
class const WebApplicationDirectory({
  /// Gets or sets a value indicating whether the directory object is editable.
  /// True when the directory is added as an optional directory, false when discovery is done
  /// manually.
  final pulumi.Input<bool?>? isEditable,

  /// Gets or sets the paths of the directory on the source machine.
  final pulumi.Input<List<String>?>? sourcePaths,

  /// Gets or sets the size of the directory on the source machine.
  final pulumi.Input<String?>? sourceSize,

  /// Storage profile for the directory on the target container.
  final pulumi.Input<TargetStorageProfile?>? storageProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isEditable': ?isEditable,
      'sourcePaths': ?sourcePaths,
      'sourceSize': ?sourceSize,
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            TargetStorageProfile,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEditable: pulumi.decodeOptionalInput(
        map['isEditable'],
        pulumi.decodeBool,
      ),
      sourcePaths: pulumi.decodeOptionalInput(
        map['sourcePaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceSize: pulumi.decodeOptionalInput(
        map['sourceSize'],
        pulumi.decodeString,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        TargetStorageProfile.fromMap,
      ),
    );
  }
}

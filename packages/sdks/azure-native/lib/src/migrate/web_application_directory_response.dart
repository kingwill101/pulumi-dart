// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_storage_profile_response.dart';

/// WebApplication directory structure.
class const WebApplicationDirectoryResponse({
  /// Gets the unique id corresponding to the application directory.
  required final pulumi.Input<String> id,

  /// Gets or sets a value indicating whether the directory object is editable.
  /// True when the directory is added as an optional directory, false when discovery is done
  /// manually.
  final pulumi.Input<bool?>? isEditable,

  /// Gets or sets the paths of the directory on the source machine.
  final pulumi.Input<List<String>?>? sourcePaths,

  /// Gets or sets the size of the directory on the source machine.
  final pulumi.Input<String?>? sourceSize,

  /// Storage profile for the directory on the target container.
  final pulumi.Input<TargetStorageProfileResponse?>? storageProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'isEditable': ?isEditable,
      'sourcePaths': ?sourcePaths,
      'sourceSize': ?sourceSize,
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            TargetStorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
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
        TargetStorageProfileResponse.fromMap,
      ),
    );
  }
}

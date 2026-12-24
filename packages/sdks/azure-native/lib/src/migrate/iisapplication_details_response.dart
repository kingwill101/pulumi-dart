// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_path_response.dart';

/// IISApplication details.
class const IISApplicationDetailsResponse({
  /// Gets or sets the application pool name.
  final pulumi.Input<String?>? applicationPoolName,

  /// Gets or sets the list of directories.
  final pulumi.Input<List<DirectoryPathResponse>?>? directories,

  /// Gets or sets a value indicating whether 32 bit applications are allowed to run on 64 bit.
  final pulumi.Input<bool?>? enable32BitApiOnWin64,

  /// Gets the ID.
  required final pulumi.Input<String> id,

  /// Gets or sets the managed pipeline mode.
  final pulumi.Input<String?>? managedPipelineMode,

  /// Second level entity for virtual directories.
  final pulumi.Input<DirectoryPathResponse?>? path,

  /// Gets or sets the runtime version.
  final pulumi.Input<String?>? runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationPoolName': ?applicationPoolName,
      'directories':
          ?pulumi.Input.mapOptionalInputValue<
            List<DirectoryPathResponse>,
            List<Map<String, dynamic>>
          >(
            directories,
            (value) =>
                pulumi.Input.encodeList<
                  DirectoryPathResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enable32BitApiOnWin64': ?enable32BitApiOnWin64,
      'id': id,
      'managedPipelineMode': ?managedPipelineMode,
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            DirectoryPathResponse,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'runtimeVersion': ?runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationPoolName: pulumi.decodeOptionalInput(
        map['applicationPoolName'],
        pulumi.decodeString,
      ),
      directories: pulumi.decodeOptionalInput(
        map['directories'],
        (value) =>
            pulumi.decodeObjectList(value, DirectoryPathResponse.fromMap),
      ),
      enable32BitApiOnWin64: pulumi.decodeOptionalInput(
        map['enable32BitApiOnWin64'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      managedPipelineMode: pulumi.decodeOptionalInput(
        map['managedPipelineMode'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        DirectoryPathResponse.fromMap,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}

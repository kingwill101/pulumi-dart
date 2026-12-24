// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_profile_response.dart';
import 'terminal_settings_response.dart';

/// The cloud shell user settings properties.
class const UserPropertiesResponse({
  /// The preferred location of the cloud shell.
  required final pulumi.Input<String> preferredLocation,

  /// The operating system type of the cloud shell. Deprecated, use preferredShellType.
  required final pulumi.Input<String> preferredOsType,

  /// The shell type of the cloud shell.
  required final pulumi.Input<String> preferredShellType,

  /// The storage profile of the user settings.
  required final pulumi.Input<StorageProfileResponse> storageProfile,

  /// Settings for terminal appearance.
  required final pulumi.Input<TerminalSettingsResponse> terminalSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preferredLocation': preferredLocation,
      'preferredOsType': preferredOsType,
      'preferredShellType': preferredShellType,
      'storageProfile':
          pulumi.Input.mapInputValue<
            StorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'terminalSettings':
          pulumi.Input.mapInputValue<
            TerminalSettingsResponse,
            Map<String, dynamic>
          >(terminalSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredLocation: pulumi.decodeInput(
        map['preferredLocation'],
        pulumi.decodeString,
      ),
      preferredOsType: pulumi.decodeInput(
        map['preferredOsType'],
        pulumi.decodeString,
      ),
      preferredShellType: pulumi.decodeInput(
        map['preferredShellType'],
        pulumi.decodeString,
      ),
      storageProfile: pulumi.decodeObjectInput(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
      ),
      terminalSettings: pulumi.decodeObjectInput(
        map['terminalSettings'],
        TerminalSettingsResponse.fromMap,
      ),
    );
  }
}

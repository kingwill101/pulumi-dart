// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_profile.dart';
import 'terminal_settings.dart';

/// The cloud shell user settings properties.
class const UserProperties({
  /// The preferred location of the cloud shell.
  required final pulumi.Input<String> preferredLocation,

  /// The operating system type of the cloud shell. Deprecated, use preferredShellType.
  required final pulumi.Input<dynamic> preferredOsType,

  /// The shell type of the cloud shell.
  required final pulumi.Input<dynamic> preferredShellType,

  /// The storage profile of the user settings.
  required final pulumi.Input<StorageProfile> storageProfile,

  /// Settings for terminal appearance.
  required final pulumi.Input<TerminalSettings> terminalSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preferredLocation': preferredLocation,
      'preferredOsType': preferredOsType,
      'preferredShellType': preferredShellType,
      'storageProfile':
          pulumi.Input.mapInputValue<StorageProfile, Map<String, dynamic>>(
            storageProfile,
            (value) => value.toMap(),
          ),
      'terminalSettings':
          pulumi.Input.mapInputValue<TerminalSettings, Map<String, dynamic>>(
            terminalSettings,
            (value) => value.toMap(),
          ),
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
        (value) => value,
      ),
      preferredShellType: pulumi.decodeInput(
        map['preferredShellType'],
        (value) => value,
      ),
      storageProfile: pulumi.decodeObjectInput(
        map['storageProfile'],
        StorageProfile.fromMap,
      ),
      terminalSettings: pulumi.decodeObjectInput(
        map['terminalSettings'],
        TerminalSettings.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_configuration.dart';

/// Specifies the operating system settings for the virtual machine.
class const OsProfileForVMInstance({
  /// Sets administrator password.
  final pulumi.Input<String?>? adminPassword,

  /// Gets or sets administrator username.
  final pulumi.Input<String?>? adminUsername,

  /// Gets or sets computer name.
  final pulumi.Input<String?>? computerName,

  /// Gets or sets the guestId.
  final pulumi.Input<String?>? guestId,

  /// Gets or sets the type of the os.
  final pulumi.Input<dynamic>? osType,

  /// Windows Configuration.
  final pulumi.Input<WindowsConfiguration?>? windowsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': ?adminPassword,
      'adminUsername': ?adminUsername,
      'computerName': ?computerName,
      'guestId': ?guestId,
      'osType': ?osType,
      'windowsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsConfiguration,
            Map<String, dynamic>
          >(windowsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminUsername: pulumi.decodeOptionalInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      computerName: pulumi.decodeOptionalInput(
        map['computerName'],
        pulumi.decodeString,
      ),
      guestId: pulumi.decodeOptionalInput(map['guestId'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], (value) => value),
      windowsConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsConfiguration'],
        WindowsConfiguration.fromMap,
      ),
    );
  }
}

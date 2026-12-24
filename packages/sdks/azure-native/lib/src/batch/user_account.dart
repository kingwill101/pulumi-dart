// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elevation_level.dart';
import 'linux_user_configuration.dart';
import 'windows_user_configuration.dart';

/// Properties used to create a user on an Azure Batch node.
class const UserAccount({
  /// nonAdmin - The auto user is a standard user without elevated access. admin - The auto user is a user with elevated access and operates with full Administrator permissions. The default value is nonAdmin.
  final pulumi.Input<ElevationLevel?>? elevationLevel,

  /// This property is ignored if specified on a Windows pool. If not specified, the user is created with the default options.
  final pulumi.Input<LinuxUserConfiguration?>? linuxUserConfiguration,

  /// The name of the user account. Names can contain any Unicode characters up to a maximum length of 20.
  required final pulumi.Input<String> name,

  /// The password for the user account.
  required final pulumi.Input<String> password,

  /// This property can only be specified if the user is on a Windows pool. If not specified and on a Windows pool, the user is created with the default options.
  final pulumi.Input<WindowsUserConfiguration?>? windowsUserConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elevationLevel':
          ?pulumi.Input.mapOptionalInputValue<ElevationLevel, String>(
            elevationLevel,
            (value) => value.wireValue,
          ),
      'linuxUserConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxUserConfiguration,
            Map<String, dynamic>
          >(linuxUserConfiguration, (value) => value.toMap()),
      'name': name,
      'password': password,
      'windowsUserConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsUserConfiguration,
            Map<String, dynamic>
          >(windowsUserConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elevationLevel: pulumi.decodeEnumOptionalInput(
        map['elevationLevel'],
        ElevationLevel.fromValue,
      ),
      linuxUserConfiguration: pulumi.decodeOptionalObjectInput(
        map['linuxUserConfiguration'],
        LinuxUserConfiguration.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      windowsUserConfiguration: pulumi.decodeOptionalObjectInput(
        map['windowsUserConfiguration'],
        WindowsUserConfiguration.fromMap,
      ),
    );
  }
}

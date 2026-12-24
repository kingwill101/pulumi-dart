// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_user_account_linux_user_configuration.dart';
import 'pool_user_account_windows_user_configuration.dart';

class const PoolUserAccount({
  /// The elevation level of the user account. "NonAdmin" - The auto user is a standard user without elevated access. "Admin" - The auto user is a user with elevated access and operates with full Administrator permissions. The default value is nonAdmin.
  required final pulumi.Input<String> elevationLevel,

  /// The `linuxUserConfiguration` block defined below is a linux-specific user configuration for the user account. This property is ignored if specified on a Windows pool. If not specified, the user is created with the default options.
  final pulumi.Input<List<PoolUserAccountLinuxUserConfiguration>?>?
  linuxUserConfigurations,

  /// The name of the user account.
  required final pulumi.Input<String> name,

  /// The password for the user account.
  required final pulumi.Input<String> password,

  /// The `windowsUserConfiguration` block defined below is a windows-specific user configuration for the user account. This property can only be specified if the user is on a Windows pool. If not specified and on a Windows pool, the user is created with the default options.
  final pulumi.Input<List<PoolUserAccountWindowsUserConfiguration>?>?
  windowsUserConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elevationLevel': elevationLevel,
      'linuxUserConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolUserAccountLinuxUserConfiguration>,
            List<Map<String, dynamic>>
          >(
            linuxUserConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PoolUserAccountLinuxUserConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'password': password,
      'windowsUserConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolUserAccountWindowsUserConfiguration>,
            List<Map<String, dynamic>>
          >(
            windowsUserConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PoolUserAccountWindowsUserConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elevationLevel: pulumi.decodeInput(
        map['elevationLevel'],
        pulumi.decodeString,
      ),
      linuxUserConfigurations: pulumi.decodeOptionalInput(
        map['linuxUserConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PoolUserAccountLinuxUserConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      windowsUserConfigurations: pulumi.decodeOptionalInput(
        map['windowsUserConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PoolUserAccountWindowsUserConfiguration.fromMap,
        ),
      ),
    );
  }
}

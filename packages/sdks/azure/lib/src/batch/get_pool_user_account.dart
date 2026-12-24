// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pool_user_account_linux_user_configuration.dart';
import 'get_pool_user_account_windows_user_configuration.dart';

class const GetPoolUserAccount({
  /// The elevation level of the user account. "NonAdmin" - The auto user is a standard user without elevated access. "Admin" - The auto user is a user with elevated access and operates with full Administrator permissions. The default value is nonAdmin.
  required final pulumi.Input<String> elevationLevel,

  /// The `linuxUserConfiguration` block defined below is a linux-specific user configuration for the user account. This property is ignored if specified on a Windows pool. If not specified, the user is created with the default options.
  required final pulumi.Input<List<GetPoolUserAccountLinuxUserConfiguration>>
  linuxUserConfigurations,

  /// The name of the Batch pool.
  required final pulumi.Input<String> name,

  /// The password for the user account.
  required final pulumi.Input<String> password,

  /// The `windowsUserConfiguration` block defined below is a windows-specific user configuration for the user account. This property can only be specified if the user is on a Windows pool. If not specified and on a Windows pool, the user is created with the default options.
  required final pulumi.Input<List<GetPoolUserAccountWindowsUserConfiguration>>
  windowsUserConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elevationLevel': elevationLevel,
      'linuxUserConfigurations':
          pulumi.Input.mapInputValue<
            List<GetPoolUserAccountLinuxUserConfiguration>,
            List<Map<String, dynamic>>
          >(
            linuxUserConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolUserAccountLinuxUserConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'password': password,
      'windowsUserConfigurations':
          pulumi.Input.mapInputValue<
            List<GetPoolUserAccountWindowsUserConfiguration>,
            List<Map<String, dynamic>>
          >(
            windowsUserConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolUserAccountWindowsUserConfiguration,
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
      linuxUserConfigurations: pulumi.decodeInput(
        map['linuxUserConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolUserAccountLinuxUserConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      windowsUserConfigurations: pulumi.decodeInput(
        map['windowsUserConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolUserAccountWindowsUserConfiguration.fromMap,
        ),
      ),
    );
  }
}

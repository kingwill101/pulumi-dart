import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_configuration_response.dart';
import 'windows_configuration_response.dart';

/// Specifies the operating system settings for the virtual machine. Some of the settings cannot be changed once VM is provisioned.
class const OSProfileResponse({
  /// Specifies the password of the administrator account. &lt;br&gt;&lt;br&gt; **Minimum-length (Windows):** 8 characters &lt;br&gt;&lt;br&gt; **Minimum-length (Linux):** 6 characters &lt;br&gt;&lt;br&gt; **Max-length (Windows):** 123 characters &lt;br&gt;&lt;br&gt; **Max-length (Linux):** 72 characters &lt;br&gt;&lt;br&gt; **Complexity requirements:** 3 out of 4 conditions below need to be fulfilled &lt;br&gt; Has lower characters &lt;br&gt;Has upper characters &lt;br&gt; Has a digit &lt;br&gt; Has a special character (Regex match [\W_]) &lt;br&gt;&lt;br&gt; **Disallowed values:** "abc@123", "P@$$w0rd", "P@ssw0rd", "P@ssword123", "Pa$$word", "pass@word1", "Password!", "Password1", "Password22", "iloveyou!" &lt;br&gt;&lt;br&gt; For resetting the password, see [How to reset the Remote Desktop service or its login password in a Windows VM](https://learn.microsoft.com/troubleshoot/azure/virtual-machines/reset-rdp) &lt;br&gt;&lt;br&gt; For resetting root password, see [Manage users, SSH, and check or repair disks on Azure Linux VMs using the VMAccess Extension](https://learn.microsoft.com/troubleshoot/azure/virtual-machines/troubleshoot-ssh-connection)
  final pulumi.Input<String?>? adminPassword,

  /// Specifies the name of the administrator account. &lt;br&gt;&lt;br&gt; This property cannot be updated after the VM is created. &lt;br&gt;&lt;br&gt; **Windows-only restriction:** Cannot end in "." &lt;br&gt;&lt;br&gt; **Disallowed values:** "administrator", "admin", "user", "user1", "test", "user2", "test1", "user3", "admin1", "1", "123", "a", "actuser", "adm", "admin2", "aspnet", "backup", "console", "david", "guest", "john", "owner", "root", "server", "sql", "support", "support_388945a0", "sys", "test2", "test3", "user4", "user5". &lt;br&gt;&lt;br&gt; **Minimum-length (Linux):** 1  character &lt;br&gt;&lt;br&gt; **Max-length (Linux):** 64 characters &lt;br&gt;&lt;br&gt; **Max-length (Windows):** 20 characters.
  final pulumi.Input<String?>? adminUsername,

  /// Specifies Windows operating system settings on the virtual machine.
  final pulumi.Input<dynamic>? osConfiguration,
}) {
  /// Typed view of [osConfiguration].
  pulumi.Output<OSProfileResponseOsConfigurationUnion?>?
  get osConfigurationValue => switch (osConfiguration) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<OSProfileResponseOsConfigurationUnion?>(
        input,
        (value) => value == null
            ? null
            : OSProfileResponseOsConfigurationUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': ?adminPassword,
      'adminUsername': ?adminUsername,
      'osConfiguration': ?osConfiguration,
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
      osConfiguration: pulumi.decodeOptionalInput(
        map['osConfiguration'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'osType' wire property.
sealed class OSProfileResponseOsConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OSProfileResponseOsConfigurationUnion item => item,
    LinuxConfigurationResponse item =>
      OSProfileResponseOsConfigurationUnionAsLinuxConfigurationResponse(item),
    WindowsConfigurationResponse item =>
      OSProfileResponseOsConfigurationUnionAsWindowsConfigurationResponse(item),
    Map map => pulumi.decodeObject(
      map,
      OSProfileResponseOsConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid OSProfileResponseOsConfigurationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['osType']) {
    'Linux' =>
      OSProfileResponseOsConfigurationUnionAsLinuxConfigurationResponse(
        LinuxConfigurationResponse.fromMap(map),
      ),
    'Windows' =>
      OSProfileResponseOsConfigurationUnionAsWindowsConfigurationResponse(
        WindowsConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown OSProfileResponseOsConfigurationUnion discriminator',
    ),
  };
}

final class const OSProfileResponseOsConfigurationUnionAsLinuxConfigurationResponse(
  final LinuxConfigurationResponse value,
) extends OSProfileResponseOsConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {'osType': 'Linux', ...value.toMap()};
}

final class const OSProfileResponseOsConfigurationUnionAsWindowsConfigurationResponse(
  final WindowsConfigurationResponse value,
) extends OSProfileResponseOsConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {'osType': 'Windows', ...value.toMap()};
}

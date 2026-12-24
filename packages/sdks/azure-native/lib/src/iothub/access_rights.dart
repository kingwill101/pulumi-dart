import 'package:pulumi/pulumi.dart' as pulumi;

/// The permissions assigned to the shared access policy.
enum AccessRights(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRegistryRead("RegistryRead"),
  valueRegistryWrite("RegistryWrite"),
  valueServiceConnect("ServiceConnect"),
  valueDeviceConnect("DeviceConnect"),
  valueRegistryReadRegistryWrite("RegistryRead, RegistryWrite"),
  valueRegistryReadServiceConnect("RegistryRead, ServiceConnect"),
  valueRegistryReadDeviceConnect("RegistryRead, DeviceConnect"),
  valueRegistryWriteServiceConnect("RegistryWrite, ServiceConnect"),
  valueRegistryWriteDeviceConnect("RegistryWrite, DeviceConnect"),
  valueServiceConnectDeviceConnect("ServiceConnect, DeviceConnect"),
  valueRegistryReadRegistryWriteServiceConnect(
    "RegistryRead, RegistryWrite, ServiceConnect",
  ),
  valueRegistryReadRegistryWriteDeviceConnect(
    "RegistryRead, RegistryWrite, DeviceConnect",
  ),
  valueRegistryReadServiceConnectDeviceConnect(
    "RegistryRead, ServiceConnect, DeviceConnect",
  ),
  valueRegistryWriteServiceConnectDeviceConnect(
    "RegistryWrite, ServiceConnect, DeviceConnect",
  ),
  valueRegistryReadRegistryWriteServiceConnectDeviceConnect(
    "RegistryRead, RegistryWrite, ServiceConnect, DeviceConnect",
  );

  static AccessRights fromValue(String value) => switch (value) {
    "RegistryRead" => .valueRegistryRead,
    "RegistryWrite" => .valueRegistryWrite,
    "ServiceConnect" => .valueServiceConnect,
    "DeviceConnect" => .valueDeviceConnect,
    "RegistryRead, RegistryWrite" => .valueRegistryReadRegistryWrite,
    "RegistryRead, ServiceConnect" => .valueRegistryReadServiceConnect,
    "RegistryRead, DeviceConnect" => .valueRegistryReadDeviceConnect,
    "RegistryWrite, ServiceConnect" => .valueRegistryWriteServiceConnect,
    "RegistryWrite, DeviceConnect" => .valueRegistryWriteDeviceConnect,
    "ServiceConnect, DeviceConnect" => .valueServiceConnectDeviceConnect,
    "RegistryRead, RegistryWrite, ServiceConnect" =>
      .valueRegistryReadRegistryWriteServiceConnect,
    "RegistryRead, RegistryWrite, DeviceConnect" =>
      .valueRegistryReadRegistryWriteDeviceConnect,
    "RegistryRead, ServiceConnect, DeviceConnect" =>
      .valueRegistryReadServiceConnectDeviceConnect,
    "RegistryWrite, ServiceConnect, DeviceConnect" =>
      .valueRegistryWriteServiceConnectDeviceConnect,
    "RegistryRead, RegistryWrite, ServiceConnect, DeviceConnect" =>
      .valueRegistryReadRegistryWriteServiceConnectDeviceConnect,
    _ => throw ArgumentError('Unknown AccessRights value: $value'),
  };
}

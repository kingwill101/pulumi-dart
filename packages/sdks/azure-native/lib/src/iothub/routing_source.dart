import 'package:pulumi/pulumi.dart' as pulumi;

/// The source that the routing rule is to be applied to, such as DeviceMessages.
enum RoutingSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueDeviceMessages("DeviceMessages"),
  valueTwinChangeEvents("TwinChangeEvents"),
  valueDeviceLifecycleEvents("DeviceLifecycleEvents"),
  valueDeviceJobLifecycleEvents("DeviceJobLifecycleEvents"),
  valueDeviceConnectionStateEvents("DeviceConnectionStateEvents");

  static RoutingSource fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "DeviceMessages" => .valueDeviceMessages,
    "TwinChangeEvents" => .valueTwinChangeEvents,
    "DeviceLifecycleEvents" => .valueDeviceLifecycleEvents,
    "DeviceJobLifecycleEvents" => .valueDeviceJobLifecycleEvents,
    "DeviceConnectionStateEvents" => .valueDeviceConnectionStateEvents,
    _ => throw ArgumentError('Unknown RoutingSource value: $value'),
  };
}

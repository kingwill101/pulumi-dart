// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_get_devices_get_devices_args_doc}
/// Arguments for getDevices.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_get_devices_get_devices_args_doc}
class const GetDevicesArgs({
  /// ID of the Global Network of the devices to retrieve.
  required final pulumi.Input<String> globalNetworkId,

  /// ID of the site of the devices to retrieve.
  final pulumi.Input<String?>? siteId,

  /// Restricts the list to the devices with these tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalNetworkId': globalNetworkId,
      'siteId': ?siteId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeOptionalInput(map['siteId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

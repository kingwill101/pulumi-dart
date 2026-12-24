// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_connection_connection_args_doc}
/// The set of arguments for Connection.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_connection_connection_args_doc}
class const ConnectionArgs({
  /// ID of the second device in the connection.
  required final pulumi.Input<String> connectedDeviceId,

  /// ID of the link for the second device.
  final pulumi.Input<String?>? connectedLinkId,

  /// Description of the connection.
  final pulumi.Input<String?>? description,

  /// ID of the first device in the connection.
  required final pulumi.Input<String> deviceId,

  /// ID of the global network.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> globalNetworkId,

  /// ID of the link for the first device.
  final pulumi.Input<String?>? linkId,

  /// Key-value tags for the connection. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedDeviceId': connectedDeviceId,
      'connectedLinkId': ?connectedLinkId,
      'description': ?description,
      'deviceId': deviceId,
      'globalNetworkId': globalNetworkId,
      'linkId': ?linkId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedDeviceId: pulumi.decodeInput(
        map['connectedDeviceId'],
        pulumi.decodeString,
      ),
      connectedLinkId: pulumi.decodeOptionalInput(
        map['connectedLinkId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceId: pulumi.decodeInput(map['deviceId'], pulumi.decodeString),
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeOptionalInput(map['linkId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

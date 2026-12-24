// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_apiconfig_channel.dart';

/// GatewayAPIConfig contains the desired config of Gateway API on this cluster.
class const GatewayAPIConfig({
  /// The Gateway API release channel to use for Gateway API.
  final pulumi.Input<GatewayAPIConfigChannel?>? channel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel':
          ?pulumi.Input.mapOptionalInputValue<GatewayAPIConfigChannel, String>(
            channel,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeEnumOptionalInput(
        map['channel'],
        GatewayAPIConfigChannel.fromValue,
      ),
    );
  }
}

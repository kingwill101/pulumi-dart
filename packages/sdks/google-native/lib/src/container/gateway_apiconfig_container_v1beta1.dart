// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_apiconfig_channel_container_v1beta1.dart';

/// GatewayAPIConfig contains the desired config of Gateway API on this cluster.
class const GatewayAPIConfigContainerV1beta1({
  /// The Gateway API release channel to use for Gateway API.
  final pulumi.Input<GatewayAPIConfigChannelContainerV1beta1?>? channel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayAPIConfigChannelContainerV1beta1,
            String
          >(channel, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeEnumOptionalInput(
        map['channel'],
        GatewayAPIConfigChannelContainerV1beta1.fromValue,
      ),
    );
  }
}

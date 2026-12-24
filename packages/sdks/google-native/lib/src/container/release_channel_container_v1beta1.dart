// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'release_channel_channel_container_v1beta1.dart';

/// ReleaseChannel indicates which release channel a cluster is subscribed to. Release channels are arranged in order of risk. When a cluster is subscribed to a release channel, Google maintains both the master version and the node version. Node auto-upgrade defaults to true and cannot be disabled.
class const ReleaseChannelContainerV1beta1({
  /// channel specifies which release channel the cluster is subscribed to.
  final pulumi.Input<ReleaseChannelChannelContainerV1beta1?>? channel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel':
          ?pulumi.Input.mapOptionalInputValue<
            ReleaseChannelChannelContainerV1beta1,
            String
          >(channel, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeEnumOptionalInput(
        map['channel'],
        ReleaseChannelChannelContainerV1beta1.fromValue,
      ),
    );
  }
}

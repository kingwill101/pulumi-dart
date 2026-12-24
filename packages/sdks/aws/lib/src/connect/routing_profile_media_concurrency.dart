// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_profile_media_concurrency_cross_channel_behavior.dart';

class const RoutingProfileMediaConcurrency({
  /// Channels that agents can handle in the Contact Control Panel (CCP). Valid values are `VOICE`, `CHAT`, `TASK`, and `EMAIL`.
  required final pulumi.Input<String> channel,

  /// Specifies the number of contacts an agent can have on a channel simultaneously. Valid Range for `VOICE`: Minimum value of `1`. Maximum value of `1`. Valid Range for `CHAT`: Minimum value of `1`. Maximum value of `10`. Valid Range for `TASK`: Minimum value of `1`. Maximum value of `10`.
  required final pulumi.Input<int> concurrency,

  /// Defines the cross-channel routing behavior for each traffic type. **Out-of-band changes are only detected when this argument is explicitly configured in your Terraform configuration.** Documented below.
  final pulumi.Input<RoutingProfileMediaConcurrencyCrossChannelBehavior?>?
  crossChannelBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': channel,
      'concurrency': concurrency,
      'crossChannelBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingProfileMediaConcurrencyCrossChannelBehavior,
            Map<String, dynamic>
          >(crossChannelBehavior, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
      concurrency: pulumi.decodeInput(map['concurrency'], pulumi.decodeInt),
      crossChannelBehavior: pulumi.decodeOptionalObjectInput(
        map['crossChannelBehavior'],
        RoutingProfileMediaConcurrencyCrossChannelBehavior.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_routing_profile_media_concurrency_cross_channel_behavior.dart';

class const GetRoutingProfileMediaConcurrency({
  /// Channels agents can handle in the Contact Control Panel (CCP) for this routing profile. Valid values are `VOICE`, `CHAT`, `TASK`.
  required final pulumi.Input<String> channel,

  /// Number of contacts an agent can have on a channel simultaneously. Valid Range for `VOICE`: Minimum value of 1. Maximum value of 1. Valid Range for `CHAT`: Minimum value of 1. Maximum value of 10. Valid Range for `TASK`: Minimum value of 1. Maximum value of 10.
  required final pulumi.Input<int> concurrency,

  /// Configuration block for cross-channel behavior. Documented below.
  required final pulumi.Input<
    List<GetRoutingProfileMediaConcurrencyCrossChannelBehavior>
  >
  crossChannelBehaviors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channel': channel,
      'concurrency': concurrency,
      'crossChannelBehaviors':
          pulumi.Input.mapInputValue<
            List<GetRoutingProfileMediaConcurrencyCrossChannelBehavior>,
            List<Map<String, dynamic>>
          >(
            crossChannelBehaviors,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoutingProfileMediaConcurrencyCrossChannelBehavior,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channel: pulumi.decodeInput(map['channel'], pulumi.decodeString),
      concurrency: pulumi.decodeInput(map['concurrency'], pulumi.decodeInt),
      crossChannelBehaviors: pulumi.decodeInput(
        map['crossChannelBehaviors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoutingProfileMediaConcurrencyCrossChannelBehavior.fromMap,
        ),
      ),
    );
  }
}

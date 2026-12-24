// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoutingProfileMediaConcurrencyCrossChannelBehavior({
  /// Specifies the cross-channel behavior for routing contacts across multiple channels. Valid values are `ROUTE_CURRENT_CHANNEL_ONLY` and `ROUTE_ANY_CHANNEL`. `ROUTE_CURRENT_CHANNEL_ONLY` restricts agents to receive contacts only from the channel they are currently handling. `ROUTE_ANY_CHANNEL` allows agents to receive contacts from any channel regardless of what they are currently handling.
  required final pulumi.Input<String> behaviorType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'behaviorType': behaviorType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behaviorType: pulumi.decodeInput(
        map['behaviorType'],
        pulumi.decodeString,
      ),
    );
  }
}

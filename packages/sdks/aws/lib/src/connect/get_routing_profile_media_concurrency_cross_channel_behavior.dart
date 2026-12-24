// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRoutingProfileMediaConcurrencyCrossChannelBehavior({
  /// Cross-channel behavior for routing contacts across multiple channels. Valid values are `ROUTE_CURRENT_CHANNEL_ONLY`, `ROUTE_ANY_CHANNEL`.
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

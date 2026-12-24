// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'moq_relay_config_lingering_subscribe.dart';
import 'moq_relay_config_upstreams.dart';

class const MoqRelayConfig({
  final pulumi.Input<MoqRelayConfigLingeringSubscribe?>? lingeringSubscribe,

  /// Upstreams are external MOQT server publishers that a relay falls back
  /// to when it has no local publisher for a requested namespace/track.
  final pulumi.Input<MoqRelayConfigUpstreams?>? upstreams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lingeringSubscribe':
          ?pulumi.Input.mapOptionalInputValue<
            MoqRelayConfigLingeringSubscribe,
            Map<String, dynamic>
          >(lingeringSubscribe, (value) => value.toMap()),
      'upstreams':
          ?pulumi.Input.mapOptionalInputValue<
            MoqRelayConfigUpstreams,
            Map<String, dynamic>
          >(upstreams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lingeringSubscribe: pulumi.decodeOptionalObjectInput(
        map['lingeringSubscribe'],
        MoqRelayConfigLingeringSubscribe.fromMap,
      ),
      upstreams: pulumi.decodeOptionalObjectInput(
        map['upstreams'],
        MoqRelayConfigUpstreams.fromMap,
      ),
    );
  }
}

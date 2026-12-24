// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_moq_relay_config_lingering_subscribe.dart';
import 'get_moq_relay_config_upstreams.dart';

class const GetMoqRelayConfig({
  required final pulumi.Input<GetMoqRelayConfigLingeringSubscribe>
  lingeringSubscribe,

  /// Upstreams are external MOQT server publishers that a relay falls back
  /// to when it has no local publisher for a requested namespace/track.
  required final pulumi.Input<GetMoqRelayConfigUpstreams> upstreams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lingeringSubscribe':
          pulumi.Input.mapInputValue<
            GetMoqRelayConfigLingeringSubscribe,
            Map<String, dynamic>
          >(lingeringSubscribe, (value) => value.toMap()),
      'upstreams':
          pulumi.Input.mapInputValue<
            GetMoqRelayConfigUpstreams,
            Map<String, dynamic>
          >(upstreams, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lingeringSubscribe: pulumi.decodeObjectInput(
        map['lingeringSubscribe'],
        GetMoqRelayConfigLingeringSubscribe.fromMap,
      ),
      upstreams: pulumi.decodeObjectInput(
        map['upstreams'],
        GetMoqRelayConfigUpstreams.fromMap,
      ),
    );
  }
}

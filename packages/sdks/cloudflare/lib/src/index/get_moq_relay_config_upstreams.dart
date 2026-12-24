// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_moq_relay_config_upstreams_upstream.dart';

class const GetMoqRelayConfigUpstreams({
  required final pulumi.Input<bool> enabled,

  /// Ordered list of upstream MOQT server publishers. Each entry is an
  /// object (not a bare string) so per-upstream configuration can be
  /// added in the future without another breaking change.
  required final pulumi.Input<List<GetMoqRelayConfigUpstreamsUpstream>>
  upstreams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'upstreams':
          pulumi.Input.mapInputValue<
            List<GetMoqRelayConfigUpstreamsUpstream>,
            List<Map<String, dynamic>>
          >(
            upstreams,
            (value) =>
                pulumi.Input.encodeList<
                  GetMoqRelayConfigUpstreamsUpstream,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      upstreams: pulumi.decodeInput(
        map['upstreams'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMoqRelayConfigUpstreamsUpstream.fromMap,
        ),
      ),
    );
  }
}

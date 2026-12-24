// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_group_configured_topology_capability.dart';

class const InterconnectGroupConfigured({
  /// (Output)
  /// How reliable this topology is configured to be, and why
  /// this group does or does not meet the requirements for the intended
  /// capability.
  /// Structure is documented below.
  final pulumi.Input<List<InterconnectGroupConfiguredTopologyCapability>?>?
  topologyCapabilities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'topologyCapabilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectGroupConfiguredTopologyCapability>,
            List<Map<String, dynamic>>
          >(
            topologyCapabilities,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectGroupConfiguredTopologyCapability,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topologyCapabilities: pulumi.decodeOptionalInput(
        map['topologyCapabilities'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectGroupConfiguredTopologyCapability.fromMap,
        ),
      ),
    );
  }
}

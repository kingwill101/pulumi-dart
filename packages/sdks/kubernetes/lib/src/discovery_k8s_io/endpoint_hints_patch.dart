// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'for_node_patch.dart';
import 'for_zone_patch.dart';

/// EndpointHints provides hints describing how an endpoint should be consumed.
class const EndpointHintsPatch({
  /// forNodes indicates the node(s) this endpoint should be consumed by when using topology aware routing. May contain a maximum of 8 entries.
  final pulumi.Input<List<ForNodePatch>?>? forNodes,

  /// forZones indicates the zone(s) this endpoint should be consumed by when using topology aware routing. May contain a maximum of 8 entries.
  final pulumi.Input<List<ForZonePatch>?>? forZones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forNodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ForNodePatch>,
            List<Map<String, dynamic>>
          >(
            forNodes,
            (value) =>
                pulumi.Input.encodeList<ForNodePatch, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'forZones':
          ?pulumi.Input.mapOptionalInputValue<
            List<ForZonePatch>,
            List<Map<String, dynamic>>
          >(
            forZones,
            (value) =>
                pulumi.Input.encodeList<ForZonePatch, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forNodes: pulumi.decodeOptionalInput(
        map['forNodes'],
        (value) => pulumi.decodeObjectList(value, ForNodePatch.fromMap),
      ),
      forZones: pulumi.decodeOptionalInput(
        map['forZones'],
        (value) => pulumi.decodeObjectList(value, ForZonePatch.fromMap),
      ),
    );
  }
}

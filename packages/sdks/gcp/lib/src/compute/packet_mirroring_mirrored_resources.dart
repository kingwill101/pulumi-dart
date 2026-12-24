// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'packet_mirroring_mirrored_resources_instance.dart';
import 'packet_mirroring_mirrored_resources_subnetwork.dart';

class const PacketMirroringMirroredResources({
  /// All the listed instances will be mirrored.  Specify at most 50.
  /// Structure is documented below.
  final pulumi.Input<List<PacketMirroringMirroredResourcesInstance>?>?
  instances,

  /// All instances in one of these subnetworks will be mirrored.
  /// Structure is documented below.
  final pulumi.Input<List<PacketMirroringMirroredResourcesSubnetwork>?>?
  subnetworks,

  /// All instances with these tags will be mirrored.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          ?pulumi.Input.mapOptionalInputValue<
            List<PacketMirroringMirroredResourcesInstance>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  PacketMirroringMirroredResourcesInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<PacketMirroringMirroredResourcesSubnetwork>,
            List<Map<String, dynamic>>
          >(
            subnetworks,
            (value) =>
                pulumi.Input.encodeList<
                  PacketMirroringMirroredResourcesSubnetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          PacketMirroringMirroredResourcesInstance.fromMap,
        ),
      ),
      subnetworks: pulumi.decodeOptionalInput(
        map['subnetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          PacketMirroringMirroredResourcesSubnetwork.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

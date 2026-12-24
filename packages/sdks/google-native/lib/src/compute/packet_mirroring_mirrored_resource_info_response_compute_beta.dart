// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'packet_mirroring_mirrored_resource_info_instance_info_response_compute_beta.dart';
import 'packet_mirroring_mirrored_resource_info_subnet_info_response_compute_beta.dart';

class const PacketMirroringMirroredResourceInfoResponseComputeBeta({
  /// A set of virtual machine instances that are being mirrored. They must live in zones contained in the same region as this packetMirroring. Note that this config will apply only to those network interfaces of the Instances that belong to the network specified in this packetMirroring. You may specify a maximum of 50 Instances.
  required final pulumi.Input<
    List<PacketMirroringMirroredResourceInfoInstanceInfoResponseComputeBeta>
  >
  instances,

  /// A set of subnetworks for which traffic from/to all VM instances will be mirrored. They must live in the same region as this packetMirroring. You may specify a maximum of 5 subnetworks.
  required final pulumi.Input<
    List<PacketMirroringMirroredResourceInfoSubnetInfoResponseComputeBeta>
  >
  subnetworks,

  /// A set of mirrored tags. Traffic from/to all VM instances that have one or more of these tags will be mirrored.
  required final pulumi.Input<List<String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          pulumi.Input.mapInputValue<
            List<
              PacketMirroringMirroredResourceInfoInstanceInfoResponseComputeBeta
            >,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  PacketMirroringMirroredResourceInfoInstanceInfoResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetworks':
          pulumi.Input.mapInputValue<
            List<
              PacketMirroringMirroredResourceInfoSubnetInfoResponseComputeBeta
            >,
            List<Map<String, dynamic>>
          >(
            subnetworks,
            (value) =>
                pulumi.Input.encodeList<
                  PacketMirroringMirroredResourceInfoSubnetInfoResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instances: pulumi.decodeInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          PacketMirroringMirroredResourceInfoInstanceInfoResponseComputeBeta
              .fromMap,
        ),
      ),
      subnetworks: pulumi.decodeInput(
        map['subnetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          PacketMirroringMirroredResourceInfoSubnetInfoResponseComputeBeta
              .fromMap,
        ),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

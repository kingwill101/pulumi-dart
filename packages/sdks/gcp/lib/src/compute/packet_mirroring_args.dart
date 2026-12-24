// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'packet_mirroring_collector_ilb.dart';
import 'packet_mirroring_filter.dart';
import 'packet_mirroring_mirrored_resources.dart';
import 'packet_mirroring_network.dart';

/// {@template pulumi_compute_packet_mirroring_packet_mirroring_args_doc}
/// The set of arguments for PacketMirroring.
/// {@endtemplate}
/// {@macro pulumi_compute_packet_mirroring_packet_mirroring_args_doc}
class const PacketMirroringArgs({
  /// The Forwarding Rule resource (of type load_balancing_scheme=INTERNAL)
  /// that will be used as collector for mirrored traffic. The
  /// specified forwarding rule must have isMirroringCollector
  /// set to true.
  /// Structure is documented below.
  required final pulumi.Input<PacketMirroringCollectorIlb> collectorIlb,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A human-readable description of the rule.
  final pulumi.Input<String?>? description,

  /// Indicates whether or not this packet mirroring takes effect. If set to FALSE, this packet mirroring
  /// policy will not be enforced on the network. The default is TRUE.
  /// Possible values are: `TRUE`, `FALSE`.
  final pulumi.Input<String?>? enable,

  /// A filter for mirrored traffic.  If unset, all traffic is mirrored.
  /// Structure is documented below.
  final pulumi.Input<PacketMirroringFilter?>? filter,

  /// A means of specifying which resources to mirror.
  /// Structure is documented below.
  required final pulumi.Input<PacketMirroringMirroredResources>
  mirroredResources,

  /// The name of the packet mirroring rule
  final pulumi.Input<String?>? name,

  /// Specifies the mirrored VPC network. Only packets in this network
  /// will be mirrored. All mirrored VMs should have a NIC in the given
  /// network. All mirrored subnetworks should belong to the given network.
  /// Structure is documented below.
  required final pulumi.Input<PacketMirroringNetwork> network,

  /// Since only one rule can be active at a time, priority is
  /// used to break ties in the case of two rules that apply to
  /// the same instances.
  final pulumi.Input<int?>? priority,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Region in which the created address should reside.
  /// If it is not provided, the provider region is used.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectorIlb':
          pulumi.Input.mapInputValue<
            PacketMirroringCollectorIlb,
            Map<String, dynamic>
          >(collectorIlb, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'enable': ?enable,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            PacketMirroringFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'mirroredResources':
          pulumi.Input.mapInputValue<
            PacketMirroringMirroredResources,
            Map<String, dynamic>
          >(mirroredResources, (value) => value.toMap()),
      'name': ?name,
      'network':
          pulumi.Input.mapInputValue<
            PacketMirroringNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'priority': ?priority,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectorIlb: pulumi.decodeObjectInput(
        map['collectorIlb'],
        PacketMirroringCollectorIlb.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        PacketMirroringFilter.fromMap,
      ),
      mirroredResources: pulumi.decodeObjectInput(
        map['mirroredResources'],
        PacketMirroringMirroredResources.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeObjectInput(
        map['network'],
        PacketMirroringNetwork.fromMap,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpokeLinkedProducerVpcNetwork({
  /// IP ranges encompassing the subnets to be excluded from peering.
  final pulumi.Input<List<String>?>? excludeExportRanges,

  /// IP ranges allowed to be included from peering.
  final pulumi.Input<List<String>?>? includeExportRanges,

  /// The URI of the Service Consumer VPC that the Producer VPC is peered with.
  required final pulumi.Input<String> network,

  /// The name of the VPC peering between the Service Consumer VPC and the Producer VPC (defined in the Tenant project) which is added to the NCC hub. This peering must be in ACTIVE state.
  required final pulumi.Input<String> peering,

  /// (Output)
  /// The URI of the Producer VPC.
  final pulumi.Input<String?>? producerNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeExportRanges': ?excludeExportRanges,
      'includeExportRanges': ?includeExportRanges,
      'network': network,
      'peering': peering,
      'producerNetwork': ?producerNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeExportRanges: pulumi.decodeOptionalInput(
        map['excludeExportRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeExportRanges: pulumi.decodeOptionalInput(
        map['includeExportRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      peering: pulumi.decodeInput(map['peering'], pulumi.decodeString),
      producerNetwork: pulumi.decodeOptionalInput(
        map['producerNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}

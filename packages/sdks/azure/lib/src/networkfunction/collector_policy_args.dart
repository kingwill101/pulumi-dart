// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_policy_ipfx_emission.dart';
import 'collector_policy_ipfx_ingestion.dart';

/// {@template pulumi_networkfunction_collector_policy_collector_policy_args_doc}
/// The set of arguments for CollectorPolicy.
/// {@endtemplate}
/// {@macro pulumi_networkfunction_collector_policy_collector_policy_args_doc}
class const CollectorPolicyArgs({
  /// An `ipfxEmission` block as defined below. Changing this forces a new Network Function Collector Policy to be created.
  required final pulumi.Input<CollectorPolicyIpfxEmission> ipfxEmission,

  /// An `ipfxIngestion` block as defined below. Changing this forces a new Network Function Collector Policy to be created.
  required final pulumi.Input<CollectorPolicyIpfxIngestion> ipfxIngestion,

  /// Specifies the Azure Region where the Network Function Collector Policy should exist. Changing this forces a new Network Function Collector Policy to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Network Function Collector Policy. Changing this forces a new Network Function Collector Policy to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags which should be assigned to the Network Function Collector Policy.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Azure Traffic Collector ID of the Network Function Collector Policy. Changing this forces a new Network Function Collector Policy to be created.
  required final pulumi.Input<String> trafficCollectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipfxEmission':
          pulumi.Input.mapInputValue<
            CollectorPolicyIpfxEmission,
            Map<String, dynamic>
          >(ipfxEmission, (value) => value.toMap()),
      'ipfxIngestion':
          pulumi.Input.mapInputValue<
            CollectorPolicyIpfxIngestion,
            Map<String, dynamic>
          >(ipfxIngestion, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
      'trafficCollectorId': trafficCollectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipfxEmission: pulumi.decodeObjectInput(
        map['ipfxEmission'],
        CollectorPolicyIpfxEmission.fromMap,
      ),
      ipfxIngestion: pulumi.decodeObjectInput(
        map['ipfxIngestion'],
        CollectorPolicyIpfxIngestion.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficCollectorId: pulumi.decodeInput(
        map['trafficCollectorId'],
        pulumi.decodeString,
      ),
    );
  }
}

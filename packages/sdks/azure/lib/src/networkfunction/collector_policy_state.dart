// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collector_policy_ipfx_emission.dart';
import 'collector_policy_ipfx_ingestion.dart';

/// Input properties used for looking up and filtering CollectorPolicy resources.
class const CollectorPolicyState({
  /// An `ipfxEmission` block as defined below. Changing this forces a new Network Function Collector Policy to be created.
  final pulumi.Input<CollectorPolicyIpfxEmission?>? ipfxEmission,

  /// An `ipfxIngestion` block as defined below. Changing this forces a new Network Function Collector Policy to be created.
  final pulumi.Input<CollectorPolicyIpfxIngestion?>? ipfxIngestion,

  /// Specifies the Azure Region where the Network Function Collector Policy should exist. Changing this forces a new Network Function Collector Policy to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Network Function Collector Policy. Changing this forces a new Network Function Collector Policy to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags which should be assigned to the Network Function Collector Policy.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Azure Traffic Collector ID of the Network Function Collector Policy. Changing this forces a new Network Function Collector Policy to be created.
  final pulumi.Input<String?>? trafficCollectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipfxEmission':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorPolicyIpfxEmission,
            Map<String, dynamic>
          >(ipfxEmission, (value) => value.toMap()),
      'ipfxIngestion':
          ?pulumi.Input.mapOptionalInputValue<
            CollectorPolicyIpfxIngestion,
            Map<String, dynamic>
          >(ipfxIngestion, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
      'trafficCollectorId': ?trafficCollectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipfxEmission: pulumi.decodeOptionalObjectInput(
        map['ipfxEmission'],
        CollectorPolicyIpfxEmission.fromMap,
      ),
      ipfxIngestion: pulumi.decodeOptionalObjectInput(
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
      trafficCollectorId: pulumi.decodeOptionalInput(
        map['trafficCollectorId'],
        pulumi.decodeString,
      ),
    );
  }
}

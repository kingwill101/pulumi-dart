// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'emission_policies_properties_format.dart';
import 'ingestion_policy_properties_format.dart';

/// {@template pulumi_networkfunction_collector_policy_args_doc}
/// The set of arguments for CollectorPolicy.
/// {@endtemplate}
/// {@macro pulumi_networkfunction_collector_policy_args_doc}
class const CollectorPolicyArgs({
  /// Azure Traffic Collector name
  required final pulumi.Input<String> azureTrafficCollectorName,

  /// Collector Policy Name
  final pulumi.Input<String?>? collectorPolicyName,

  /// Emission policies.
  final pulumi.Input<List<EmissionPoliciesPropertiesFormat>?>? emissionPolicies,

  /// Ingestion policies.
  final pulumi.Input<IngestionPolicyPropertiesFormat?>? ingestionPolicy,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureTrafficCollectorName': azureTrafficCollectorName,
      'collectorPolicyName': ?collectorPolicyName,
      'emissionPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmissionPoliciesPropertiesFormat>,
            List<Map<String, dynamic>>
          >(
            emissionPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  EmissionPoliciesPropertiesFormat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingestionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            IngestionPolicyPropertiesFormat,
            Map<String, dynamic>
          >(ingestionPolicy, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureTrafficCollectorName: pulumi.decodeInput(
        map['azureTrafficCollectorName'],
        pulumi.decodeString,
      ),
      collectorPolicyName: pulumi.decodeOptionalInput(
        map['collectorPolicyName'],
        pulumi.decodeString,
      ),
      emissionPolicies: pulumi.decodeOptionalInput(
        map['emissionPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          EmissionPoliciesPropertiesFormat.fromMap,
        ),
      ),
      ingestionPolicy: pulumi.decodeOptionalObjectInput(
        map['ingestionPolicy'],
        IngestionPolicyPropertiesFormat.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

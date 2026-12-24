// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enclave_endpoint_destination_rule.dart';

/// {@template pulumi_mission_enclave_endpoint_args_doc}
/// The set of arguments for EnclaveEndpoint.
/// {@endtemplate}
/// {@macro pulumi_mission_enclave_endpoint_args_doc}
class const EnclaveEndpointArgs({
  /// The name of the Enclave Endpoint Resource
  final pulumi.Input<String?>? enclaveEndpointName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Enclave Endpoint Rule Collection.
  required final pulumi.Input<List<EnclaveEndpointDestinationRule>>
  ruleCollection,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the enclaveResource Resource
  required final pulumi.Input<String> virtualEnclaveName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enclaveEndpointName': ?enclaveEndpointName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'ruleCollection':
          pulumi.Input.mapInputValue<
            List<EnclaveEndpointDestinationRule>,
            List<Map<String, dynamic>>
          >(
            ruleCollection,
            (value) =>
                pulumi.Input.encodeList<
                  EnclaveEndpointDestinationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'virtualEnclaveName': virtualEnclaveName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enclaveEndpointName: pulumi.decodeOptionalInput(
        map['enclaveEndpointName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollection: pulumi.decodeInput(
        map['ruleCollection'],
        (value) => pulumi.decodeObjectList(
          value,
          EnclaveEndpointDestinationRule.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualEnclaveName: pulumi.decodeInput(
        map['virtualEnclaveName'],
        pulumi.decodeString,
      ),
    );
  }
}

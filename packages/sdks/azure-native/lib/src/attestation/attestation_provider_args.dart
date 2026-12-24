// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attestation_service_creation_specific_params.dart';

/// {@template pulumi_attestation_attestation_provider_args_doc}
/// The set of arguments for AttestationProvider.
/// {@endtemplate}
/// {@macro pulumi_attestation_attestation_provider_args_doc}
class const AttestationProviderArgs({
  /// The supported Azure location where the attestation provider should be created.
  final pulumi.Input<String?>? location,

  /// Properties of the attestation provider
  required final pulumi.Input<AttestationServiceCreationSpecificParams>
  properties,

  /// Name of the attestation provider.
  final pulumi.Input<String?>? providerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The tags that will be assigned to the attestation provider.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            AttestationServiceCreationSpecificParams,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'providerName': ?providerName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        AttestationServiceCreationSpecificParams.fromMap,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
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

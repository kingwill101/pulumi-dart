// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activated_resource_reference_response.dart';
import 'resource_reference_response.dart';
import 'system_data_response.dart';

/// Result data returned by getTunnelPolicy.
class const GetTunnelPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,
  final String? deploymentStatus,

  /// Domains referenced by this tunnel policy.
  final List<ActivatedResourceReferenceResponse>? domains,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Provisioning status
  final String? provisioningState,

  /// Read only system data
  final SystemDataResponse? systemData,

  /// Target Groups referenced by this tunnel policy.
  final List<ResourceReferenceResponse>? targetGroups,

  /// Protocol this tunnel will use for allowing traffic to backends.
  final String? tunnelType,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deploymentStatus': ?deploymentStatus,
      'domains': ?switch (domains) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ActivatedResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'targetGroups': ?switch (targetGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tunnelType': ?tunnelType,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeOptional(
        map['domains'],
        (value) => pulumi.decodeObjectList(
          value,
          ActivatedResourceReferenceResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetGroups: pulumi.decodeOptional(
        map['targetGroups'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      tunnelType: pulumi.decodeOptional(map['tunnelType'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

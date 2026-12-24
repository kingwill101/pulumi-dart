// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_extended_community_rule_response.dart';
import 'system_data_response.dart';

/// Result data returned by getIpExtendedCommunity.
class const GetIpExtendedCommunityResult({
  /// Administrative state of the resource.
  final String? administrativeState,

  /// Switch configuration description.
  final String? annotation,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Configuration state of the resource.
  final String? configurationState,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// List of IP Extended Community Rules.
  final List<IpExtendedCommunityRuleResponse>? ipExtendedCommunityRules,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': ?administrativeState,
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'id': ?id,
      'ipExtendedCommunityRules': ?switch (ipExtendedCommunityRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            IpExtendedCommunityRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      annotation: pulumi.decodeOptional(map['annotation'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipExtendedCommunityRules: pulumi.decodeOptional(
        map['ipExtendedCommunityRules'],
        (value) => pulumi.decodeObjectList(
          value,
          IpExtendedCommunityRuleResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

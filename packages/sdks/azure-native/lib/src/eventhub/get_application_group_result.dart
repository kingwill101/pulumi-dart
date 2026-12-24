// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'throttling_policy_response.dart';

/// Result data returned by getApplicationGroup.
class const GetApplicationGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Unique identifier for application group.Supports SAS(SASKeyName=KeyName) or AAD(AADAppID=Guid)
  final String? clientAppGroupIdentifier,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Determines if Application Group is allowed to create connection with namespace or not. Once the isEnabled is set to false, all the existing connections of application group gets dropped and no new connections will be allowed
  final bool? isEnabled,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// List of group policies that define the behavior of application group. The policies can support resource governance scenarios such as limiting ingress or egress traffic.
  final List<ThrottlingPolicyResponse>? policies,

  /// The system meta data relating to this resource.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.EventHub/Namespaces" or "Microsoft.EventHub/Namespaces/EventHubs"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clientAppGroupIdentifier': ?clientAppGroupIdentifier,
      'id': ?id,
      'isEnabled': ?isEnabled,
      'location': ?location,
      'name': ?name,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ThrottlingPolicyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clientAppGroupIdentifier: pulumi.decodeOptional(
        map['clientAppGroupIdentifier'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isEnabled: pulumi.decodeOptional(map['isEnabled'], pulumi.decodeBool),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) =>
            pulumi.decodeObjectList(value, ThrottlingPolicyResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

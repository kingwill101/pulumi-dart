// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovery_error_response.dart';

/// Discovery rule properties for an Azure Resource Graph query
class const ResourceGraphQueryDiscoveryRulePropertiesResponse({
  /// Whether to add all recommended signals to the discovered entities.
  required final pulumi.Input<String> addRecommendedSignals,

  /// Reference to the name of the authentication setting which is used for querying Azure Resource Graph. The same authentication setting will also be assigned to any discovered entities.
  required final pulumi.Input<String> authenticationSetting,

  /// Date when the discovery rule was (soft-)deleted.
  required final pulumi.Input<String> deletionDate,

  /// Whether to create relationships between the discovered entities based on a set of built-in rules. These relationships cannot be manually deleted.
  required final pulumi.Input<String> discoverRelationships,

  /// Discovery rule relationship discovery behavior
  /// Expected value is 'ResourceGraphQuery'.
  required final pulumi.Input<String> discoveryRuleKind,

  /// Display name
  final pulumi.Input<String?>? displayName,

  /// Name of the entity which represents the discovery rule. Note: It might take a few minutes after creating the discovery rule until the entity is created.
  required final pulumi.Input<String> entityName,

  /// Error details if the last discovery operation failed.
  required final pulumi.Input<DiscoveryErrorResponse> error,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Azure Resource Graph query text in KQL syntax. The query must return at least a column named 'id' which contains the resource ID of the discovered resources.
  required final pulumi.Input<String> resourceGraphQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addRecommendedSignals': addRecommendedSignals,
      'authenticationSetting': authenticationSetting,
      'deletionDate': deletionDate,
      'discoverRelationships': discoverRelationships,
      'discoveryRuleKind': discoveryRuleKind,
      'displayName': ?displayName,
      'entityName': entityName,
      'error':
          pulumi.Input.mapInputValue<
            DiscoveryErrorResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'resourceGraphQuery': resourceGraphQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addRecommendedSignals: pulumi.decodeInput(
        map['addRecommendedSignals'],
        pulumi.decodeString,
      ),
      authenticationSetting: pulumi.decodeInput(
        map['authenticationSetting'],
        pulumi.decodeString,
      ),
      deletionDate: pulumi.decodeInput(
        map['deletionDate'],
        pulumi.decodeString,
      ),
      discoverRelationships: pulumi.decodeInput(
        map['discoverRelationships'],
        pulumi.decodeString,
      ),
      discoveryRuleKind: pulumi.decodeInput(
        map['discoveryRuleKind'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      entityName: pulumi.decodeInput(map['entityName'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        DiscoveryErrorResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGraphQuery: pulumi.decodeInput(
        map['resourceGraphQuery'],
        pulumi.decodeString,
      ),
    );
  }
}

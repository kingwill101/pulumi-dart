// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovery_error_response.dart';

/// Discovery rule properties for an Application Insights topology query
class const ApplicationInsightsTopologyDiscoveryRulePropertiesResponse({
  /// Whether to add all recommended signals to the discovered entities.
  required final pulumi.Input<String> addRecommendedSignals,

  /// Application Insights resource ID
  required final pulumi.Input<String> applicationInsightsResourceId,

  /// Reference to the name of the authentication setting which is used for querying Azure Resource Graph. The same authentication setting will also be assigned to any discovered entities.
  required final pulumi.Input<String> authenticationSetting,

  /// Date when the discovery rule was (soft-)deleted.
  required final pulumi.Input<String> deletionDate,

  /// Whether to create relationships between the discovered entities based on a set of built-in rules. These relationships cannot be manually deleted.
  required final pulumi.Input<String> discoverRelationships,

  /// Discovery rule relationship discovery behavior
  /// Expected value is 'ApplicationInsightsTopology'.
  required final pulumi.Input<String> discoveryRuleKind,

  /// Display name
  final pulumi.Input<String?>? displayName,

  /// Name of the entity which represents the discovery rule. Note: It might take a few minutes after creating the discovery rule until the entity is created.
  required final pulumi.Input<String> entityName,

  /// Error details if the last discovery operation failed.
  required final pulumi.Input<DiscoveryErrorResponse> error,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addRecommendedSignals': addRecommendedSignals,
      'applicationInsightsResourceId': applicationInsightsResourceId,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addRecommendedSignals: pulumi.decodeInput(
        map['addRecommendedSignals'],
        pulumi.decodeString,
      ),
      applicationInsightsResourceId: pulumi.decodeInput(
        map['applicationInsightsResourceId'],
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
    );
  }
}

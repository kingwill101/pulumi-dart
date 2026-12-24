// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Discovery rule properties for an Application Insights topology query
class const ApplicationInsightsTopologyDiscoveryRuleProperties({
  /// Whether to add all recommended signals to the discovered entities.
  required final pulumi.Input<dynamic> addRecommendedSignals,

  /// Application Insights resource ID
  required final pulumi.Input<String> applicationInsightsResourceId,

  /// Reference to the name of the authentication setting which is used for querying Azure Resource Graph. The same authentication setting will also be assigned to any discovered entities.
  required final pulumi.Input<String> authenticationSetting,

  /// Whether to create relationships between the discovered entities based on a set of built-in rules. These relationships cannot be manually deleted.
  required final pulumi.Input<dynamic> discoverRelationships,

  /// Discovery rule relationship discovery behavior
  /// Expected value is 'ApplicationInsightsTopology'.
  required final pulumi.Input<String> discoveryRuleKind,

  /// Display name
  final pulumi.Input<String?>? displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addRecommendedSignals': addRecommendedSignals,
      'applicationInsightsResourceId': applicationInsightsResourceId,
      'authenticationSetting': authenticationSetting,
      'discoverRelationships': discoverRelationships,
      'discoveryRuleKind': discoveryRuleKind,
      'displayName': ?displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addRecommendedSignals: pulumi.decodeInput(
        map['addRecommendedSignals'],
        (value) => value,
      ),
      applicationInsightsResourceId: pulumi.decodeInput(
        map['applicationInsightsResourceId'],
        pulumi.decodeString,
      ),
      authenticationSetting: pulumi.decodeInput(
        map['authenticationSetting'],
        pulumi.decodeString,
      ),
      discoverRelationships: pulumi.decodeInput(
        map['discoverRelationships'],
        (value) => value,
      ),
      discoveryRuleKind: pulumi.decodeInput(
        map['discoveryRuleKind'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
    );
  }
}

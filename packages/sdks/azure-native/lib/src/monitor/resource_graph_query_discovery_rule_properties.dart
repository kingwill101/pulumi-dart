// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Discovery rule properties for an Azure Resource Graph query
class const ResourceGraphQueryDiscoveryRuleProperties({
  /// Whether to add all recommended signals to the discovered entities.
  required final pulumi.Input<dynamic> addRecommendedSignals,

  /// Reference to the name of the authentication setting which is used for querying Azure Resource Graph. The same authentication setting will also be assigned to any discovered entities.
  required final pulumi.Input<String> authenticationSetting,

  /// Whether to create relationships between the discovered entities based on a set of built-in rules. These relationships cannot be manually deleted.
  required final pulumi.Input<dynamic> discoverRelationships,

  /// Discovery rule relationship discovery behavior
  /// Expected value is 'ResourceGraphQuery'.
  required final pulumi.Input<String> discoveryRuleKind,

  /// Display name
  final pulumi.Input<String?>? displayName,

  /// Azure Resource Graph query text in KQL syntax. The query must return at least a column named 'id' which contains the resource ID of the discovered resources.
  required final pulumi.Input<String> resourceGraphQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addRecommendedSignals': addRecommendedSignals,
      'authenticationSetting': authenticationSetting,
      'discoverRelationships': discoverRelationships,
      'discoveryRuleKind': discoveryRuleKind,
      'displayName': ?displayName,
      'resourceGraphQuery': resourceGraphQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addRecommendedSignals: pulumi.decodeInput(
        map['addRecommendedSignals'],
        (value) => value,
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
      resourceGraphQuery: pulumi.decodeInput(
        map['resourceGraphQuery'],
        pulumi.decodeString,
      ),
    );
  }
}

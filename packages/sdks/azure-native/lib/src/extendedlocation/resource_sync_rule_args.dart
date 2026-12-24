// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_sync_rule_properties_selector.dart';

/// {@template pulumi_extendedlocation_resource_sync_rule_args_doc}
/// The set of arguments for ResourceSyncRule.
/// {@endtemplate}
/// {@macro pulumi_extendedlocation_resource_sync_rule_args_doc}
class const ResourceSyncRuleArgs({
  /// Resource Sync Rule name.
  final pulumi.Input<String?>? childResourceName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Priority represents a priority of the Resource Sync Rule
  final pulumi.Input<int?>? priority,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Custom Locations name.
  required final pulumi.Input<String> resourceName,

  /// A label selector is composed of two parts, matchLabels and matchExpressions. The first part, matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of matchExpressions, whose key field is 'key', the operator is 'In', and the values array contains only 'value'. The second part, matchExpressions is a list of resource selector requirements. Valid operators include In, NotIn, Exists, and DoesNotExist. The values set must be non-empty in the case of In and NotIn. The values set must be empty in the case of Exists and DoesNotExist. All of the requirements, from both matchLabels and matchExpressions must all be satisfied in order to match.
  final pulumi.Input<ResourceSyncRulePropertiesSelector?>? selector,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// For an unmapped custom resource, its labels will be used to find matching resource sync rules. If this resource sync rule is one of the matching rules with highest priority, then the unmapped custom resource will be projected to the target resource group associated with this resource sync rule. The user creating this resource sync rule should have write permissions on the target resource group and this write permission will be validated when creating the resource sync rule.
  final pulumi.Input<String?>? targetResourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childResourceName': ?childResourceName,
      'location': ?location,
      'priority': ?priority,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSyncRulePropertiesSelector,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'tags': ?tags,
      'targetResourceGroup': ?targetResourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childResourceName: pulumi.decodeOptionalInput(
        map['childResourceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        ResourceSyncRulePropertiesSelector.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceGroup: pulumi.decodeOptionalInput(
        map['targetResourceGroup'],
        pulumi.decodeString,
      ),
    );
  }
}

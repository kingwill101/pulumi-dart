// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_component_analytics_item_properties.dart';

/// {@template pulumi_applicationinsights_analytics_item_args_doc}
/// The set of arguments for AnalyticsItem.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_analytics_item_args_doc}
class const AnalyticsItemArgs({
  /// The content of this item
  final pulumi.Input<String?>? content,

  /// Internally assigned unique id of the item definition.
  final pulumi.Input<String?>? id,

  /// The user-defined name of the item.
  final pulumi.Input<String?>? name,

  /// Flag indicating whether or not to force save an item. This allows overriding an item if it already exists.
  final pulumi.Input<bool?>? overrideItem,

  /// A set of properties that can be defined in the context of a specific item type. Each type may have its own properties.
  final pulumi.Input<ApplicationInsightsComponentAnalyticsItemProperties?>?
  properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  required final pulumi.Input<String> resourceName,

  /// Enum indicating if this item definition is owned by a specific user or is shared between all users with access to the Application Insights component.
  final pulumi.Input<dynamic>? scope,

  /// Enum indicating if this item definition is owned by a specific user or is shared between all users with access to the Application Insights component.
  required final pulumi.Input<String> scopePath,

  /// Enum indicating the type of the Analytics item.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'id': ?id,
      'name': ?name,
      'overrideItem': ?overrideItem,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationInsightsComponentAnalyticsItemProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'scope': ?scope,
      'scopePath': scopePath,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overrideItem: pulumi.decodeOptionalInput(
        map['overrideItem'],
        pulumi.decodeBool,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ApplicationInsightsComponentAnalyticsItemProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], (value) => value),
      scopePath: pulumi.decodeInput(map['scopePath'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}

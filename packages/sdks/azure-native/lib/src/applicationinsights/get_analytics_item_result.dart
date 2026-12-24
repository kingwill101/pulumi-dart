// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_component_analytics_item_properties_response.dart';

/// Result data returned by getAnalyticsItem.
class const GetAnalyticsItemResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The content of this item
  final String? content,

  /// Internally assigned unique id of the item definition.
  final String? id,

  /// The user-defined name of the item.
  final String? name,

  /// A set of properties that can be defined in the context of a specific item type. Each type may have its own properties.
  final ApplicationInsightsComponentAnalyticsItemPropertiesResponse? properties,

  /// Enum indicating if this item definition is owned by a specific user or is shared between all users with access to the Application Insights component.
  final String? scope,

  /// Date and time in UTC when this item was created.
  final String? timeCreated,

  /// Date and time in UTC of the last modification that was made to this item.
  final String? timeModified,

  /// Enum indicating the type of the Analytics item.
  final String? type,

  /// This instance's version of the data model. This can change as new features are added.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'content': ?content,
      'id': ?id,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'scope': ?scope,
      'timeCreated': ?timeCreated,
      'timeModified': ?timeModified,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        ApplicationInsightsComponentAnalyticsItemPropertiesResponse.fromMap,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      timeModified: pulumi.decodeOptional(
        map['timeModified'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}

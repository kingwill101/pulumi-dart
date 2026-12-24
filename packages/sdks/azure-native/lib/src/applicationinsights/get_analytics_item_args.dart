// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applicationinsights_get_analytics_item_args_doc}
/// Arguments for getAnalyticsItem.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_get_analytics_item_args_doc}
class const GetAnalyticsItemArgs({
  /// The Id of a specific item defined in the Application Insights component
  final pulumi.Input<String?>? id,

  /// The name of a specific item defined in the Application Insights component
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  required final pulumi.Input<String> resourceName,

  /// Enum indicating if this item definition is owned by a specific user or is shared between all users with access to the Application Insights component.
  required final pulumi.Input<String> scopePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'scopePath': scopePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      scopePath: pulumi.decodeInput(map['scopePath'], pulumi.decodeString),
    );
  }
}

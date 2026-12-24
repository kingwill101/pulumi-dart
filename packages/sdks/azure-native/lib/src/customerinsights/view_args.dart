// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_view_args_doc}
/// The set of arguments for View.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_view_args_doc}
class const ViewArgs({
  /// View definition.
  required final pulumi.Input<String> definition,

  /// Localized display name for the view.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// the user ID.
  final pulumi.Input<String?>? userId,

  /// The name of the view.
  final pulumi.Input<String?>? viewName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition': definition,
      'displayName': ?displayName,
      'hubName': hubName,
      'resourceGroupName': resourceGroupName,
      'userId': ?userId,
      'viewName': ?viewName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeInput(map['definition'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      viewName: pulumi.decodeOptionalInput(
        map['viewName'],
        pulumi.decodeString,
      ),
    );
  }
}

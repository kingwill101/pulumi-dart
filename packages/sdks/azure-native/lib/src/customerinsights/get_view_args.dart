// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_get_view_args_doc}
/// Arguments for getView.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_get_view_args_doc}
class const GetViewArgs({
  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The user ID. Use * to retrieve hub level view.
  required final pulumi.Input<String> userId,

  /// The name of the view.
  required final pulumi.Input<String> viewName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubName': hubName,
      'resourceGroupName': resourceGroupName,
      'userId': userId,
      'viewName': viewName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
      viewName: pulumi.decodeInput(map['viewName'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_get_relationship_link_args_doc}
/// Arguments for getRelationshipLink.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_get_relationship_link_args_doc}
class const GetRelationshipLinkArgs({
  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the relationship link.
  required final pulumi.Input<String> relationshipLinkName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubName': hubName,
      'relationshipLinkName': relationshipLinkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      relationshipLinkName: pulumi.decodeInput(
        map['relationshipLinkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

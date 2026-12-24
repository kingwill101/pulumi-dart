// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_get_resource_anchor_get_resource_anchor_args_doc}
/// Arguments for getResourceAnchor.
/// {@endtemplate}
/// {@macro pulumi_oracle_get_resource_anchor_get_resource_anchor_args_doc}
class const GetResourceAnchorArgs({
  /// The name of this Oracle Resource Anchor.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Oracle Resource Anchor exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

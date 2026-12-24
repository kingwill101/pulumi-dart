// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_bookmark_relation_args_doc}
/// Arguments for getBookmarkRelation.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_bookmark_relation_args_doc}
class const GetBookmarkRelationArgs({
  /// Bookmark ID
  required final pulumi.Input<String> bookmarkId,

  /// Relation Name
  required final pulumi.Input<String> relationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bookmarkId': bookmarkId,
      'relationName': relationName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bookmarkId: pulumi.decodeInput(map['bookmarkId'], pulumi.decodeString),
      relationName: pulumi.decodeInput(
        map['relationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

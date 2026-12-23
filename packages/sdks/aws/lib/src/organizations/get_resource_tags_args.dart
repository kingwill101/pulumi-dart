// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_resource_tags_get_resource_tags_args_doc}
/// Arguments for getResourceTags.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_resource_tags_get_resource_tags_args_doc}
class GetResourceTagsArgs {
  /// ID of the resource with the tags to list. You can specify any of the following taggable resources: an AWS account (specify the account ID number); an organizational unit (specify the OU ID that begins with `ou-` and looks similar to `ou-1a2b-34uvwxyz`); a root (specify the root ID that begins with `r-` and looks similar to `r-1a2b`); or a policy (specify the policy ID that begins with `p-` and looks similar to `p-12abcdefg3`).
  final pulumi.Input<String> resourceId;
  /// Map of key=value pairs for each tag set on the resource.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [GetResourceTagsArgs].
  /// [resourceId] ID of the resource with the tags to list. You can specify any of the following taggable resources: an AWS account (specify the account ID number); an organizational unit (specify the OU ID that begins with `ou-` and looks similar to `ou-1a2b-34uvwxyz`); a root (specify the root ID that begins with `r-` and looks similar to `r-1a2b`); or a policy (specify the policy ID that begins with `p-` and looks similar to `p-12abcdefg3`).
  /// [tags] Map of key=value pairs for each tag set on the resource.
  const GetResourceTagsArgs({
    required this.resourceId,
    this.tags,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceId': resourceId,
      'tags': ?tags,
    };
  }

  factory GetResourceTagsArgs.fromMap(Map<String, dynamic> map) {
    return GetResourceTagsArgs(
      resourceId: pulumi.Input.fromValue(map['resourceId'] as String),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
    );
  }
}

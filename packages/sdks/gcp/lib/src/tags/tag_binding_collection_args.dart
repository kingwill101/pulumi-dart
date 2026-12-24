// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_tags_tag_binding_collection_tag_binding_collection_args_doc}
/// The set of arguments for TagBindingCollection.
/// {@endtemplate}
/// {@macro pulumi_tags_tag_binding_collection_tag_binding_collection_args_doc}
class const TagBindingCollectionArgs({
  /// The full resource name of the resource to which the tags are bound. E.g. //cloudresourcemanager.googleapis.com/projects/123
  required final pulumi.Input<String> fullResourceName,

  /// The location of the TagBindingCollection.
  final pulumi.Input<String?>? location,

  /// A map of tag keys to values directly bound to this resource, specified in namespaced format.
  /// For example:
  /// "123/environment": "production"
  /// Keys must be namespaced names of TagKeys, and values must be short names of TagValues.
  /// This field is non-authoritative. Terraform will only manage the precise tags present in this map.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullResourceName': fullResourceName,
      'location': ?location,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullResourceName: pulumi.decodeInput(
        map['fullResourceName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

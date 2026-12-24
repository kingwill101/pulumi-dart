// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_image_get_image_args_doc}
/// Arguments for getImage.
/// {@endtemplate}
/// {@macro pulumi_index_get_image_get_image_args_doc}
class const GetImageArgs({
  /// The id of the image
  final pulumi.Input<int?>? id,

  /// The name of the image.
  final pulumi.Input<String?>? name,

  /// The slug of the official image.
  ///
  /// If `name` is specified, you may also specify:
  final pulumi.Input<String?>? slug,

  /// Restrict the search to one of the following categories of images:
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'slug': ?slug,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      slug: pulumi.decodeOptionalInput(map['slug'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}

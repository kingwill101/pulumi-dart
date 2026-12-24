// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_custom_image_custom_image_args_doc}
/// The set of arguments for CustomImage.
/// {@endtemplate}
/// {@macro pulumi_index_custom_image_custom_image_args_doc}
class const CustomImageArgs({
  /// An optional description for the image.
  final pulumi.Input<String?>? description,

  /// An optional distribution name for the image. Valid values are documented [here](https://docs.digitalocean.com/reference/api/digitalocean/#tag/Images/operation/images_create_custom)
  final pulumi.Input<String?>? distribution,

  /// A name for the Custom Image.
  final pulumi.Input<String?>? name,

  /// A list of regions. (Currently only one is supported).
  required final pulumi.Input<List<String>> regions,

  /// A list of optional tags for the image.
  final pulumi.Input<List<String>?>? tags,

  /// A URL from which the custom Linux virtual machine image may be retrieved.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'distribution': ?distribution,
      'name': ?name,
      'regions': regions,
      'tags': ?tags,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      distribution: pulumi.decodeOptionalInput(
        map['distribution'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

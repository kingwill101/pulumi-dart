// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomPageAssetsResult({
  /// A short description of the custom asset.
  required final pulumi.Input<String> description,

  /// The unique name of the custom asset. Can only contain letters (A-Z, a-z), numbers (0-9), and underscores (_).
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> lastUpdated,

  /// The unique name of the custom asset. Can only contain letters (A-Z, a-z), numbers (0-9), and underscores (_).
  required final pulumi.Input<String> name,

  /// The size of the asset content in bytes.
  required final pulumi.Input<int> sizeBytes,

  /// The URL where the asset content is fetched from.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'id': id,
      'lastUpdated': lastUpdated,
      'name': name,
      'sizeBytes': sizeBytes,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sizeBytes: pulumi.decodeInput(map['sizeBytes'], pulumi.decodeInt),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

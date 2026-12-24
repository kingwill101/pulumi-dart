// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ControlPromoteActionSearchLinkPromotion({
  /// The description of the promoted link.
  final pulumi.Input<String?>? description,

  /// The document to promote.
  final pulumi.Input<String?>? document,

  /// Return promotions for basic site search.
  final pulumi.Input<bool?>? enabled,

  /// The image URI of the promoted link.
  final pulumi.Input<String?>? imageUri,

  /// The title of the promoted link.
  required final pulumi.Input<String> title,

  /// The URI to promote.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'document': ?document,
      'enabled': ?enabled,
      'imageUri': ?imageUri,
      'title': title,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      document: pulumi.decodeOptionalInput(
        map['document'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      imageUri: pulumi.decodeOptionalInput(
        map['imageUri'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiReferenceResponse({
  /// Brand color
  final pulumi.Input<String?>? brandColor,

  /// The custom API description
  final pulumi.Input<String?>? description,

  /// The display name
  final pulumi.Input<String?>? displayName,

  /// The icon URI
  final pulumi.Input<String?>? iconUri,

  /// Resource reference id
  final pulumi.Input<String?>? id,

  /// The name of the API
  final pulumi.Input<String?>? name,

  /// The JSON representation of the swagger
  final pulumi.Input<dynamic>? swagger,

  /// Resource reference type
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brandColor': ?brandColor,
      'description': ?description,
      'displayName': ?displayName,
      'iconUri': ?iconUri,
      'id': ?id,
      'name': ?name,
      'swagger': ?swagger,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brandColor: pulumi.decodeOptionalInput(
        map['brandColor'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      iconUri: pulumi.decodeOptionalInput(map['iconUri'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      swagger: pulumi.decodeOptionalInput(map['swagger'], (value) => value),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional information about every inline event.
class const InlineEventPropertiesResponse({
  /// The dataSchemaUrl for the inline event.
  final pulumi.Input<String?>? dataSchemaUrl,

  /// The description for the inline event.
  final pulumi.Input<String?>? description,

  /// The displayName for the inline event.
  final pulumi.Input<String?>? displayName,

  /// The documentationUrl for the inline event.
  final pulumi.Input<String?>? documentationUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSchemaUrl': ?dataSchemaUrl,
      'description': ?description,
      'displayName': ?displayName,
      'documentationUrl': ?documentationUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSchemaUrl: pulumi.decodeOptionalInput(
        map['dataSchemaUrl'],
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
      documentationUrl: pulumi.decodeOptionalInput(
        map['documentationUrl'],
        pulumi.decodeString,
      ),
    );
  }
}

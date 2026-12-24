// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataConnectorMetadata({
  /// The party that authored the connector, e.g. "Google" or a third-party provider name.
  final pulumi.Input<String?>? author,

  /// Human-readable description of the connector.
  final pulumi.Input<String?>? description,

  /// Free-form, multi-line note about the connector's capabilities.
  final pulumi.Input<String?>? note,

  /// Short, subtitle-length description of the connector.
  final pulumi.Input<String?>? shortDescription,

  /// Display title of the connector.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author,
      'description': ?description,
      'note': ?note,
      'shortDescription': ?shortDescription,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptionalInput(map['author'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      note: pulumi.decodeOptionalInput(map['note'], pulumi.decodeString),
      shortDescription: pulumi.decodeOptionalInput(
        map['shortDescription'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The schema object.
class const SchemaResponse({
  /// Connection ID associated with this schema
  final pulumi.Input<String?>? connectionId,

  /// Content of the schema
  final pulumi.Input<String?>? content,

  /// The direction of the schema.
  final pulumi.Input<String?>? direction,

  /// ID associated with this schema
  final pulumi.Input<String?>? id,

  /// Name of the schema
  final pulumi.Input<String?>? name,

  /// The Schema Type
  final pulumi.Input<String?>? schemaType,

  /// Uri containing SAS token for the zipped schema
  final pulumi.Input<String?>? schemaUri,

  /// Status of the schema
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': ?connectionId,
      'content': ?content,
      'direction': ?direction,
      'id': ?id,
      'name': ?name,
      'schemaType': ?schemaType,
      'schemaUri': ?schemaUri,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schemaType: pulumi.decodeOptionalInput(
        map['schemaType'],
        pulumi.decodeString,
      ),
      schemaUri: pulumi.decodeOptionalInput(
        map['schemaUri'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}

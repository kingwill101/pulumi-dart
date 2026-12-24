// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines sources for the suggest/search APIs.
class const SourceResponse({
  /// Source name for content indexed by the Indexing API.
  required final pulumi.Input<String> name,

  /// Predefined content source for Google Apps.
  required final pulumi.Input<String> predefinedSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'predefinedSource': predefinedSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      predefinedSource: pulumi.decodeInput(
        map['predefinedSource'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_predefined_source.dart';

/// Defines sources for the suggest/search APIs.
class const Source({
  /// Source name for content indexed by the Indexing API.
  final pulumi.Input<String?>? name,

  /// Predefined content source for Google Apps.
  final pulumi.Input<SourcePredefinedSource?>? predefinedSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'predefinedSource':
          ?pulumi.Input.mapOptionalInputValue<SourcePredefinedSource, String>(
            predefinedSource,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      predefinedSource: pulumi.decodeEnumOptionalInput(
        map['predefinedSource'],
        SourcePredefinedSource.fromValue,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetadataFeedFilters({
  /// The aspect types that you want to listen to. Depending on how the aspect is attached to the entry, in the format: projects/{project_id_or_number}/locations/{location}/aspectTypes/{aspect_type_id}.
  final pulumi.Input<List<String>?>? aspectTypes,

  /// The type of change that you want to listen to. If not specified, all changes are published.
  final pulumi.Input<List<String>?>? changeTypes,

  /// The entry types that you want to listen to, specified as relative resource names in the format projects/{project_id_or_number}/locations/{location}/entryTypes/{entry_type_id}. Only entries that belong to the specified entry types are published.
  final pulumi.Input<List<String>?>? entryTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aspectTypes': ?aspectTypes,
      'changeTypes': ?changeTypes,
      'entryTypes': ?entryTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aspectTypes: pulumi.decodeOptionalInput(
        map['aspectTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      changeTypes: pulumi.decodeOptionalInput(
        map['changeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      entryTypes: pulumi.decodeOptionalInput(
        map['entryTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

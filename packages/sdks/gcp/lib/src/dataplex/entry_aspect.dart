// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_aspect_aspect.dart';

class const EntryAspect({
  /// A nested object resource.
  /// Structure is documented below.
  required final pulumi.Input<EntryAspectAspect> aspect,

  /// Depending on how the aspect is attached to the entry, the format of the aspect key can be one of the following:
  /// If the aspect is attached directly to the entry: {project_number}.{locationId}.{aspectTypeId}
  /// If the aspect is attached to an entry's path: {project_number}.{locationId}.{aspectTypeId}@{path}
  required final pulumi.Input<String> aspectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aspect':
          pulumi.Input.mapInputValue<EntryAspectAspect, Map<String, dynamic>>(
            aspect,
            (value) => value.toMap(),
          ),
      'aspectKey': aspectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aspect: pulumi.decodeObjectInput(
        map['aspect'],
        EntryAspectAspect.fromMap,
      ),
      aspectKey: pulumi.decodeInput(map['aspectKey'], pulumi.decodeString),
    );
  }
}

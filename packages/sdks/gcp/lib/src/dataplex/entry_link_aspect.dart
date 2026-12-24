// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_link_aspect_aspect.dart';

class const EntryLinkAspect({
  /// A nested object resource.
  /// Structure is documented below.
  required final pulumi.Input<EntryLinkAspectAspect> aspect,

  /// The map keys of the Aspects which the service should modify.
  /// It should be the aspect type reference in the format `{project_number}.{location_id}.{aspect_type_id}`.
  required final pulumi.Input<String> aspectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aspect':
          pulumi.Input.mapInputValue<
            EntryLinkAspectAspect,
            Map<String, dynamic>
          >(aspect, (value) => value.toMap()),
      'aspectKey': aspectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aspect: pulumi.decodeObjectInput(
        map['aspect'],
        EntryLinkAspectAspect.fromMap,
      ),
      aspectKey: pulumi.decodeInput(map['aspectKey'], pulumi.decodeString),
    );
  }
}

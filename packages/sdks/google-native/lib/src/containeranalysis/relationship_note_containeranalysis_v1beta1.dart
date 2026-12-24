// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'relationship_note_type_containeranalysis_v1beta1.dart';

/// RelationshipNote represents an SPDX Relationship section: https://spdx.github.io/spdx-spec/7-relationships-between-SPDX-elements/
class const RelationshipNoteContaineranalysisV1beta1({
  /// The type of relationship between the source and target SPDX elements
  final pulumi.Input<RelationshipNoteTypeContaineranalysisV1beta1?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            RelationshipNoteTypeContaineranalysisV1beta1,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        RelationshipNoteTypeContaineranalysisV1beta1.fromValue,
      ),
    );
  }
}

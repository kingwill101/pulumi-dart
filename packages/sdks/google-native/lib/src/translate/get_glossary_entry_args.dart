// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_translate_v3_get_glossary_entry_args_doc}
/// Arguments for getGlossaryEntry.
/// {@endtemplate}
/// {@macro pulumi_translate_v3_get_glossary_entry_args_doc}
class const GetGlossaryEntryArgs({
  required final pulumi.Input<String> glossaryEntryId,
  required final pulumi.Input<String> glossaryId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'glossaryEntryId': glossaryEntryId,
      'glossaryId': glossaryId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      glossaryEntryId: pulumi.decodeInput(
        map['glossaryEntryId'],
        pulumi.decodeString,
      ),
      glossaryId: pulumi.decodeInput(map['glossaryId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

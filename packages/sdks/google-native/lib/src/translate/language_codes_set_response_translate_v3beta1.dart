// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Used with equivalent term set glossaries.
class const LanguageCodesSetResponseTranslateV3beta1({
  /// The BCP-47 language code(s) for terms defined in the glossary. All entries are unique. The list contains at least two entries. Expected to be an exact match for GlossaryTerm.language_code.
  required final pulumi.Input<List<String>> languageCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'languageCodes': languageCodes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageCodes: pulumi.decodeInput(
        map['languageCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

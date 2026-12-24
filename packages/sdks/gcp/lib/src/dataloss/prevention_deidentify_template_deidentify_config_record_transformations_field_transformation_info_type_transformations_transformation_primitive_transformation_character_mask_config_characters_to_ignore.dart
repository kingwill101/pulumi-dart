// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationCharacterMaskConfigCharactersToIgnore({
  /// Characters to not transform when masking. Only one of this or `commonCharactersToIgnore` must be specified.
  final pulumi.Input<String?>? charactersToSkip,

  /// Common characters to not transform when masking. Useful to avoid removing punctuation. Only one of this or `charactersToSkip` must be specified.
  /// Possible values are: `NUMERIC`, `ALPHA_UPPER_CASE`, `ALPHA_LOWER_CASE`, `PUNCTUATION`, `WHITESPACE`.
  final pulumi.Input<String?>? commonCharactersToIgnore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'charactersToSkip': ?charactersToSkip,
      'commonCharactersToIgnore': ?commonCharactersToIgnore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      charactersToSkip: pulumi.decodeOptionalInput(
        map['charactersToSkip'],
        pulumi.decodeString,
      ),
      commonCharactersToIgnore: pulumi.decodeOptionalInput(
        map['commonCharactersToIgnore'],
        pulumi.decodeString,
      ),
    );
  }
}

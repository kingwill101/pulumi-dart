// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDeidentifyTemplateDeidentifyConfigRecordTransformationsFieldTransformationInfoTypeTransformationsTransformationPrimitiveTransformationReplaceDictionaryConfigWordList({
  /// Words or phrases defining the dictionary. The dictionary must contain at least one phrase and every phrase must contain at least 2 characters that are letters or digits.
  required final pulumi.Input<List<String>> words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'words': words};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      words: pulumi.decodeInput(
        map['words'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QaQuestionAnswerChoice({
  /// Boolean value.
  final pulumi.Input<bool?>? boolValue,

  /// A short string used as an identifier.
  final pulumi.Input<String?>? key,

  /// A value of "Not Applicable (N/A)". If provided, this field may only
  /// be set to `true`. If a question receives this answer, it will be
  /// excluded from any score calculations.
  final pulumi.Input<bool?>? naValue,

  /// Numerical value.
  final pulumi.Input<double?>? numValue,

  /// Numerical score of the answer, used for generating the overall score of
  /// a QaScorecardResult. If the answer uses na_value, this field is unused.
  final pulumi.Input<double?>? score,

  /// String value.
  final pulumi.Input<String?>? strValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolValue': ?boolValue,
      'key': ?key,
      'naValue': ?naValue,
      'numValue': ?numValue,
      'score': ?score,
      'strValue': ?strValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolValue: pulumi.decodeOptionalInput(
        map['boolValue'],
        pulumi.decodeBool,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      naValue: pulumi.decodeOptionalInput(map['naValue'], pulumi.decodeBool),
      numValue: pulumi.decodeOptionalInput(
        map['numValue'],
        pulumi.decodeNumber,
      ),
      score: pulumi.decodeOptionalInput(map['score'], pulumi.decodeNumber),
      strValue: pulumi.decodeOptionalInput(
        map['strValue'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'as2_agreement_content.dart';
import 'edifact_agreement_content.dart';
import 'x12_agreement_content.dart';

/// The integration account agreement content.
class const AgreementContent({
  /// The AS2 agreement content.
  final pulumi.Input<AS2AgreementContent?>? aS2,

  /// The EDIFACT agreement content.
  final pulumi.Input<EdifactAgreementContent?>? edifact,

  /// The X12 agreement content.
  final pulumi.Input<X12AgreementContent?>? x12,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aS2':
          ?pulumi.Input.mapOptionalInputValue<
            AS2AgreementContent,
            Map<String, dynamic>
          >(aS2, (value) => value.toMap()),
      'edifact':
          ?pulumi.Input.mapOptionalInputValue<
            EdifactAgreementContent,
            Map<String, dynamic>
          >(edifact, (value) => value.toMap()),
      'x12':
          ?pulumi.Input.mapOptionalInputValue<
            X12AgreementContent,
            Map<String, dynamic>
          >(x12, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aS2: pulumi.decodeOptionalObjectInput(
        map['aS2'],
        AS2AgreementContent.fromMap,
      ),
      edifact: pulumi.decodeOptionalObjectInput(
        map['edifact'],
        EdifactAgreementContent.fromMap,
      ),
      x12: pulumi.decodeOptionalObjectInput(
        map['x12'],
        X12AgreementContent.fromMap,
      ),
    );
  }
}

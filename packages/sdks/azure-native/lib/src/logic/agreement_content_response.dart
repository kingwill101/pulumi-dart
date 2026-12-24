// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'as2_agreement_content_response.dart';
import 'edifact_agreement_content_response.dart';
import 'x12_agreement_content_response.dart';

/// The integration account agreement content.
class const AgreementContentResponse({
  /// The AS2 agreement content.
  final pulumi.Input<AS2AgreementContentResponse?>? aS2,

  /// The EDIFACT agreement content.
  final pulumi.Input<EdifactAgreementContentResponse?>? edifact,

  /// The X12 agreement content.
  final pulumi.Input<X12AgreementContentResponse?>? x12,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aS2':
          ?pulumi.Input.mapOptionalInputValue<
            AS2AgreementContentResponse,
            Map<String, dynamic>
          >(aS2, (value) => value.toMap()),
      'edifact':
          ?pulumi.Input.mapOptionalInputValue<
            EdifactAgreementContentResponse,
            Map<String, dynamic>
          >(edifact, (value) => value.toMap()),
      'x12':
          ?pulumi.Input.mapOptionalInputValue<
            X12AgreementContentResponse,
            Map<String, dynamic>
          >(x12, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aS2: pulumi.decodeOptionalObjectInput(
        map['aS2'],
        AS2AgreementContentResponse.fromMap,
      ),
      edifact: pulumi.decodeOptionalObjectInput(
        map['edifact'],
        EdifactAgreementContentResponse.fromMap,
      ),
      x12: pulumi.decodeOptionalObjectInput(
        map['x12'],
        X12AgreementContentResponse.fromMap,
      ),
    );
  }
}

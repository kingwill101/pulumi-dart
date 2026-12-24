// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edifact_one_way_agreement_response.dart';

/// The Edifact agreement content.
class const EdifactAgreementContentResponse({
  /// The EDIFACT one-way receive agreement.
  required final pulumi.Input<EdifactOneWayAgreementResponse> receiveAgreement,

  /// The EDIFACT one-way send agreement.
  required final pulumi.Input<EdifactOneWayAgreementResponse> sendAgreement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'receiveAgreement':
          pulumi.Input.mapInputValue<
            EdifactOneWayAgreementResponse,
            Map<String, dynamic>
          >(receiveAgreement, (value) => value.toMap()),
      'sendAgreement':
          pulumi.Input.mapInputValue<
            EdifactOneWayAgreementResponse,
            Map<String, dynamic>
          >(sendAgreement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      receiveAgreement: pulumi.decodeObjectInput(
        map['receiveAgreement'],
        EdifactOneWayAgreementResponse.fromMap,
      ),
      sendAgreement: pulumi.decodeObjectInput(
        map['sendAgreement'],
        EdifactOneWayAgreementResponse.fromMap,
      ),
    );
  }
}

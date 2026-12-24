// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'x12_one_way_agreement_response.dart';

/// The X12 agreement content.
class const X12AgreementContentResponse({
  /// The X12 one-way receive agreement.
  required final pulumi.Input<X12OneWayAgreementResponse> receiveAgreement,

  /// The X12 one-way send agreement.
  required final pulumi.Input<X12OneWayAgreementResponse> sendAgreement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'receiveAgreement':
          pulumi.Input.mapInputValue<
            X12OneWayAgreementResponse,
            Map<String, dynamic>
          >(receiveAgreement, (value) => value.toMap()),
      'sendAgreement':
          pulumi.Input.mapInputValue<
            X12OneWayAgreementResponse,
            Map<String, dynamic>
          >(sendAgreement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      receiveAgreement: pulumi.decodeObjectInput(
        map['receiveAgreement'],
        X12OneWayAgreementResponse.fromMap,
      ),
      sendAgreement: pulumi.decodeObjectInput(
        map['sendAgreement'],
        X12OneWayAgreementResponse.fromMap,
      ),
    );
  }
}

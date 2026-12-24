// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'as2_one_way_agreement_response.dart';

/// The integration account AS2 agreement content.
class const AS2AgreementContentResponse({
  /// The AS2 one-way receive agreement.
  required final pulumi.Input<AS2OneWayAgreementResponse> receiveAgreement,

  /// The AS2 one-way send agreement.
  required final pulumi.Input<AS2OneWayAgreementResponse> sendAgreement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'receiveAgreement':
          pulumi.Input.mapInputValue<
            AS2OneWayAgreementResponse,
            Map<String, dynamic>
          >(receiveAgreement, (value) => value.toMap()),
      'sendAgreement':
          pulumi.Input.mapInputValue<
            AS2OneWayAgreementResponse,
            Map<String, dynamic>
          >(sendAgreement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      receiveAgreement: pulumi.decodeObjectInput(
        map['receiveAgreement'],
        AS2OneWayAgreementResponse.fromMap,
      ),
      sendAgreement: pulumi.decodeObjectInput(
        map['sendAgreement'],
        AS2OneWayAgreementResponse.fromMap,
      ),
    );
  }
}

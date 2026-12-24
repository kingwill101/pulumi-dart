// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'as2_one_way_agreement.dart';

/// The integration account AS2 agreement content.
class const AS2AgreementContent({
  /// The AS2 one-way receive agreement.
  required final pulumi.Input<AS2OneWayAgreement> receiveAgreement,

  /// The AS2 one-way send agreement.
  required final pulumi.Input<AS2OneWayAgreement> sendAgreement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'receiveAgreement':
          pulumi.Input.mapInputValue<AS2OneWayAgreement, Map<String, dynamic>>(
            receiveAgreement,
            (value) => value.toMap(),
          ),
      'sendAgreement':
          pulumi.Input.mapInputValue<AS2OneWayAgreement, Map<String, dynamic>>(
            sendAgreement,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      receiveAgreement: pulumi.decodeObjectInput(
        map['receiveAgreement'],
        AS2OneWayAgreement.fromMap,
      ),
      sendAgreement: pulumi.decodeObjectInput(
        map['sendAgreement'],
        AS2OneWayAgreement.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edifact_one_way_agreement.dart';

/// The Edifact agreement content.
class const EdifactAgreementContent({
  /// The EDIFACT one-way receive agreement.
  required final pulumi.Input<EdifactOneWayAgreement> receiveAgreement,

  /// The EDIFACT one-way send agreement.
  required final pulumi.Input<EdifactOneWayAgreement> sendAgreement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'receiveAgreement':
          pulumi.Input.mapInputValue<
            EdifactOneWayAgreement,
            Map<String, dynamic>
          >(receiveAgreement, (value) => value.toMap()),
      'sendAgreement':
          pulumi.Input.mapInputValue<
            EdifactOneWayAgreement,
            Map<String, dynamic>
          >(sendAgreement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      receiveAgreement: pulumi.decodeObjectInput(
        map['receiveAgreement'],
        EdifactOneWayAgreement.fromMap,
      ),
      sendAgreement: pulumi.decodeObjectInput(
        map['sendAgreement'],
        EdifactOneWayAgreement.fromMap,
      ),
    );
  }
}

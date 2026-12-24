// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransactionInfoResponse({
  /// // [Alpha] Id of the transaction.
  required final pulumi.Input<String> transactionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'transactionId': transactionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transactionId: pulumi.decodeInput(
        map['transactionId'],
        pulumi.decodeString,
      ),
    );
  }
}

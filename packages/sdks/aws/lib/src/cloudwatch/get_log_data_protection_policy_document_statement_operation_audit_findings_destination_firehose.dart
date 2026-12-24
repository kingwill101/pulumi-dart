// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLogDataProtectionPolicyDocumentStatementOperationAuditFindingsDestinationFirehose({
  /// Name of the Kinesis Firehose Delivery Stream to send findings to.
  required final pulumi.Input<String> deliveryStream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deliveryStream': deliveryStream};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryStream: pulumi.decodeInput(
        map['deliveryStream'],
        pulumi.decodeString,
      ),
    );
  }
}

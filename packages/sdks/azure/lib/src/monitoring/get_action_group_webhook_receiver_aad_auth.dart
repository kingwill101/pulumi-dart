// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGroupWebhookReceiverAadAuth({
  required final pulumi.Input<String> identifierUri,
  required final pulumi.Input<String> objectId,

  /// The Tenant ID for the subscription containing this Event Hub.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifierUri': identifierUri,
      'objectId': objectId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifierUri: pulumi.decodeInput(
        map['identifierUri'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}

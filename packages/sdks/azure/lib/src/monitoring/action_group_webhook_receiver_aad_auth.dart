// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGroupWebhookReceiverAadAuth({
  /// The identifier URI for AAD auth.
  final pulumi.Input<String?>? identifierUri,

  /// The webhook application object Id for AAD auth.
  required final pulumi.Input<String> objectId,

  /// The tenant id for AAD auth.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifierUri': ?identifierUri,
      'objectId': objectId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifierUri: pulumi.decodeOptionalInput(
        map['identifierUri'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}

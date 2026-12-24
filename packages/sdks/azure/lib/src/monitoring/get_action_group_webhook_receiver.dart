// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_action_group_webhook_receiver_aad_auth.dart';

class const GetActionGroupWebhookReceiver({
  required final pulumi.Input<List<GetActionGroupWebhookReceiverAadAuth>>
  aadAuths,

  /// Specifies the name of the Action Group.
  required final pulumi.Input<String> name,

  /// The URI where webhooks should be sent.
  required final pulumi.Input<String> serviceUri,

  /// Indicates whether to use common alert schema.
  required final pulumi.Input<bool> useCommonAlertSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuths':
          pulumi.Input.mapInputValue<
            List<GetActionGroupWebhookReceiverAadAuth>,
            List<Map<String, dynamic>>
          >(
            aadAuths,
            (value) =>
                pulumi.Input.encodeList<
                  GetActionGroupWebhookReceiverAadAuth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'serviceUri': serviceUri,
      'useCommonAlertSchema': useCommonAlertSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuths: pulumi.decodeInput(
        map['aadAuths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGroupWebhookReceiverAadAuth.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serviceUri: pulumi.decodeInput(map['serviceUri'], pulumi.decodeString),
      useCommonAlertSchema: pulumi.decodeInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}

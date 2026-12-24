// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dialogflow_v2beta1_get_intent_dialogflow_v2beta1_args_doc}
/// Arguments for getIntent.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2beta1_get_intent_dialogflow_v2beta1_args_doc}
class const GetIntentDialogflowV2beta1Args({
  required final pulumi.Input<String> intentId,
  final pulumi.Input<String?>? intentView,
  final pulumi.Input<String?>? languageCode,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intentId': intentId,
      'intentView': ?intentView,
      'languageCode': ?languageCode,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intentId: pulumi.decodeInput(map['intentId'], pulumi.decodeString),
      intentView: pulumi.decodeOptionalInput(
        map['intentView'],
        pulumi.decodeString,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

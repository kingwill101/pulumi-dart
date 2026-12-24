// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_fulfillment_conditional_cases.dart';
import 'google_cloud_dialogflow_cx_v3beta1_response_message.dart';

/// The list of messages or conditional cases to activate for this case.
class const GoogleCloudDialogflowCxV3beta1FulfillmentConditionalCasesCaseCaseContent({
  /// Additional cases to be evaluated.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1FulfillmentConditionalCases?
  >?
  additionalCases,

  /// Returned message.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1ResponseMessage?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCases':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1FulfillmentConditionalCases,
            Map<String, dynamic>
          >(additionalCases, (value) => value.toMap()),
      'message':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1ResponseMessage,
            Map<String, dynamic>
          >(message, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCases: pulumi.decodeOptionalObjectInput(
        map['additionalCases'],
        GoogleCloudDialogflowCxV3beta1FulfillmentConditionalCases.fromMap,
      ),
      message: pulumi.decodeOptionalObjectInput(
        map['message'],
        GoogleCloudDialogflowCxV3beta1ResponseMessage.fromMap,
      ),
    );
  }
}

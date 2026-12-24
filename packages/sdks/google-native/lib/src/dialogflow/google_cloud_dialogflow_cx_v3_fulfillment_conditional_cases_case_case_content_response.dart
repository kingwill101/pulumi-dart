// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_fulfillment_conditional_cases_response.dart';
import 'google_cloud_dialogflow_cx_v3_response_message_response.dart';

/// The list of messages or conditional cases to activate for this case.
class const GoogleCloudDialogflowCxV3FulfillmentConditionalCasesCaseCaseContentResponse({
  /// Additional cases to be evaluated.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3FulfillmentConditionalCasesResponse
  >
  additionalCases,

  /// Returned message.
  required final pulumi.Input<GoogleCloudDialogflowCxV3ResponseMessageResponse>
  message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCases':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3FulfillmentConditionalCasesResponse,
            Map<String, dynamic>
          >(additionalCases, (value) => value.toMap()),
      'message':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3ResponseMessageResponse,
            Map<String, dynamic>
          >(message, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCases: pulumi.decodeObjectInput(
        map['additionalCases'],
        GoogleCloudDialogflowCxV3FulfillmentConditionalCasesResponse.fromMap,
      ),
      message: pulumi.decodeObjectInput(
        map['message'],
        GoogleCloudDialogflowCxV3ResponseMessageResponse.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_fulfillment_conditional_cases_case_case_content_response.dart';

/// Each case has a Boolean condition. When it is evaluated to be True, the corresponding messages will be selected and evaluated recursively.
class const GoogleCloudDialogflowCxV3beta1FulfillmentConditionalCasesCaseResponse({
  /// A list of case content.
  required final pulumi.Input<
    List<
      GoogleCloudDialogflowCxV3beta1FulfillmentConditionalCasesCaseCaseContentResponse
    >
  >
  caseContent,

  /// The condition to activate and select this case. Empty means the condition is always true. The condition is evaluated against form parameters or session parameters. See the [conditions reference](https://cloud.google.com/dialogflow/cx/docs/reference/condition).
  required final pulumi.Input<String> condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseContent':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowCxV3beta1FulfillmentConditionalCasesCaseCaseContentResponse
            >,
            List<Map<String, dynamic>>
          >(
            caseContent,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1FulfillmentConditionalCasesCaseCaseContentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'condition': condition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseContent: pulumi.decodeInput(
        map['caseContent'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1FulfillmentConditionalCasesCaseCaseContentResponse
              .fromMap,
        ),
      ),
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
    );
  }
}

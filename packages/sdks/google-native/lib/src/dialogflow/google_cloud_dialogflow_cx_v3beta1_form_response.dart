// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_form_parameter_response.dart';

/// A form is a data model that groups related parameters that can be collected from the user. The process in which the agent prompts the user and collects parameter values from the user is called form filling. A form can be added to a page. When form filling is done, the filled parameters will be written to the session.
class const GoogleCloudDialogflowCxV3beta1FormResponse({
  /// Parameters to collect from the user.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1FormParameterResponse>
  >
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1FormParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1FormParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1FormParameterResponse.fromMap,
        ),
      ),
    );
  }
}

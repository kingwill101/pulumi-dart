// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_form_parameter.dart';

/// A form is a data model that groups related parameters that can be collected from the user. The process in which the agent prompts the user and collects parameter values from the user is called form filling. A form can be added to a page. When form filling is done, the filled parameters will be written to the session.
class const GoogleCloudDialogflowCxV3Form({
  /// Parameters to collect from the user.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3FormParameter>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3FormParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3FormParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3FormParameter.fromMap,
        ),
      ),
    );
  }
}

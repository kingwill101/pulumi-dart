// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_coordinate_response.dart';
import 'google_cloud_integrations_v1alpha_next_task_response.dart';

/// Configuration detail of a error catch task
class const GoogleCloudIntegrationsV1alphaErrorCatcherConfigResponse({
  /// Optional. User-provided description intended to give more business context about the error catcher config.
  required final pulumi.Input<String> description,

  /// An error catcher id is string representation for the error catcher config. Within a workflow, error_catcher_id uniquely identifies an error catcher config among all error catcher configs for the workflow
  required final pulumi.Input<String> errorCatcherId,

  /// A number to uniquely identify each error catcher config within the workflow on UI.
  required final pulumi.Input<String> errorCatcherNumber,

  /// Optional. The user created label for a particular error catcher. Optional.
  required final pulumi.Input<String> label,

  /// Optional. Informs the front-end application where to draw this error catcher config on the UI.
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaCoordinateResponse>
  position,

  /// The set of start tasks that are to be executed for the error catch flow
  required final pulumi.Input<
    List<GoogleCloudIntegrationsV1alphaNextTaskResponse>
  >
  startErrorTasks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'errorCatcherId': errorCatcherId,
      'errorCatcherNumber': errorCatcherNumber,
      'label': label,
      'position':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaCoordinateResponse,
            Map<String, dynamic>
          >(position, (value) => value.toMap()),
      'startErrorTasks':
          pulumi.Input.mapInputValue<
            List<GoogleCloudIntegrationsV1alphaNextTaskResponse>,
            List<Map<String, dynamic>>
          >(
            startErrorTasks,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudIntegrationsV1alphaNextTaskResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      errorCatcherId: pulumi.decodeInput(
        map['errorCatcherId'],
        pulumi.decodeString,
      ),
      errorCatcherNumber: pulumi.decodeInput(
        map['errorCatcherNumber'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      position: pulumi.decodeObjectInput(
        map['position'],
        GoogleCloudIntegrationsV1alphaCoordinateResponse.fromMap,
      ),
      startErrorTasks: pulumi.decodeInput(
        map['startErrorTasks'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudIntegrationsV1alphaNextTaskResponse.fromMap,
        ),
      ),
    );
  }
}

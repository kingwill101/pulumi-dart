// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'curation_endpoint.dart';
import 'curation_plugin_instance_action.dart';

/// Input properties used for looking up and filtering Curation resources.
class const CurationState({
  /// The time at which the curation was created.
  final pulumi.Input<String?>? createTime,

  /// The ID to use for the curation resource, which will become the final
  /// component of the curations's resource name. This field is optional.
  /// * If provided, the same will be used. The service will throw an error if
  /// the specified ID is already used by another curation resource in the API
  /// hub.
  /// * If not provided, a system generated ID will be used.
  /// This value should be 4-500 characters, and valid characters
  /// are /a-z[0-9]-_/.
  final pulumi.Input<String?>? curationId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The description of the curation.
  final pulumi.Input<String?>? description,

  /// The display name of the curation.
  final pulumi.Input<String?>? displayName,

  /// The endpoint to be triggered for curation.
  /// The endpoint will be invoked with a request payload containing
  /// ApiMetadata.
  /// Response should contain curated data in the form of
  /// ApiMetadata.
  /// Structure is documented below.
  final pulumi.Input<CurationEndpoint?>? endpoint,

  /// The error code of the last execution of the curation. The error code is
  /// populated only when the last execution state is failed.
  /// Possible values:
  /// ERROR_CODE_UNSPECIFIED
  /// INTERNAL_ERROR
  /// UNAUTHORIZED
  final pulumi.Input<String?>? lastExecutionErrorCode,

  /// Error message describing the failure, if any, during the last execution of
  /// the curation.
  final pulumi.Input<String?>? lastExecutionErrorMessage,

  /// The last execution state of the curation.
  /// Possible values:
  /// LAST_EXECUTION_STATE_UNSPECIFIED
  /// SUCCEEDED
  /// FAILED
  final pulumi.Input<String?>? lastExecutionState,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. The name of the curation.
  /// Format:
  /// `projects/{project}/locations/{location}/curations/{curation}`
  final pulumi.Input<String?>? name,

  /// The plugin instances and associated actions that are using the curation.
  /// Note: A particular curation could be used by multiple plugin instances or
  /// multiple actions in a plugin instance.
  /// Structure is documented below.
  final pulumi.Input<List<CurationPluginInstanceAction>?>?
  pluginInstanceActions,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The time at which the curation was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'curationId': ?curationId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'endpoint':
          ?pulumi.Input.mapOptionalInputValue<
            CurationEndpoint,
            Map<String, dynamic>
          >(endpoint, (value) => value.toMap()),
      'lastExecutionErrorCode': ?lastExecutionErrorCode,
      'lastExecutionErrorMessage': ?lastExecutionErrorMessage,
      'lastExecutionState': ?lastExecutionState,
      'location': ?location,
      'name': ?name,
      'pluginInstanceActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CurationPluginInstanceAction>,
            List<Map<String, dynamic>>
          >(
            pluginInstanceActions,
            (value) =>
                pulumi.Input.encodeList<
                  CurationPluginInstanceAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      curationId: pulumi.decodeOptionalInput(
        map['curationId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalObjectInput(
        map['endpoint'],
        CurationEndpoint.fromMap,
      ),
      lastExecutionErrorCode: pulumi.decodeOptionalInput(
        map['lastExecutionErrorCode'],
        pulumi.decodeString,
      ),
      lastExecutionErrorMessage: pulumi.decodeOptionalInput(
        map['lastExecutionErrorMessage'],
        pulumi.decodeString,
      ),
      lastExecutionState: pulumi.decodeOptionalInput(
        map['lastExecutionState'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pluginInstanceActions: pulumi.decodeOptionalInput(
        map['pluginInstanceActions'],
        (value) => pulumi.decodeObjectList(
          value,
          CurationPluginInstanceAction.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}

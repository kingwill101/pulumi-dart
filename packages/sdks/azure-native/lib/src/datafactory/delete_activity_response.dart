// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'dataset_reference_response.dart';
import 'linked_service_reference_response.dart';
import 'log_storage_settings_response.dart';
import 'user_property_response.dart';

/// Delete activity.
class const DeleteActivityResponse({
  /// Delete activity dataset reference.
  required final pulumi.Input<DatasetReferenceResponse> dataset,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Whether to record detailed logs of delete-activity execution. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableLogging,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Log storage settings customer need to provide when enableLogging is true.
  final pulumi.Input<LogStorageSettingsResponse?>? logStorageSettings,

  /// The max concurrent connections to connect data source at the same time.
  final pulumi.Input<int?>? maxConcurrentConnections,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// If true, files or sub-folders under current folder path will be deleted recursively. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? recursive,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Delete activity store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Type of activity.
  /// Expected value is 'Delete'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          pulumi.Input.mapInputValue<
            DatasetReferenceResponse,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'enableLogging': ?enableLogging,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'logStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LogStorageSettingsResponse,
            Map<String, dynamic>
          >(logStorageSettings, (value) => value.toMap()),
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'recursive': ?recursive,
      'state': ?state,
      'storeSettings': ?storeSettings,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<
                  UserPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        DatasetReferenceResponse.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableLogging: pulumi.decodeOptionalInput(
        map['enableLogging'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      logStorageSettings: pulumi.decodeOptionalObjectInput(
        map['logStorageSettings'],
        LogStorageSettingsResponse.fromMap,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      recursive: pulumi.decodeOptionalInput(map['recursive'], (value) => value),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      storeSettings: pulumi.decodeOptionalInput(
        map['storeSettings'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
    );
  }
}

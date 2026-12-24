// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'dataset_reference_response.dart';
import 'linked_service_reference_response.dart';
import 'log_settings_response.dart';
import 'log_storage_settings_response.dart';
import 'redirect_incompatible_row_settings_response.dart';
import 'skip_error_file_response.dart';
import 'staging_settings_response.dart';
import 'user_property_response.dart';

/// Copy activity.
class const CopyActivityResponse({
  /// Maximum number of data integration units that can be used to perform this data movement. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? dataIntegrationUnits,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Whether to skip incompatible row. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableSkipIncompatibleRow,

  /// Specifies whether to copy data via an interim staging. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableStaging,

  /// List of inputs for the activity.
  final pulumi.Input<List<DatasetReferenceResponse>?>? inputs,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Log settings customer needs provide when enabling log.
  final pulumi.Input<LogSettingsResponse?>? logSettings,

  /// (Deprecated. Please use LogSettings) Log storage settings customer need to provide when enabling session log.
  final pulumi.Input<LogStorageSettingsResponse?>? logStorageSettings,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// List of outputs for the activity.
  final pulumi.Input<List<DatasetReferenceResponse>?>? outputs,

  /// Maximum number of concurrent sessions opened on the source or sink to avoid overloading the data store. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? parallelCopies,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Preserve rules.
  final pulumi.Input<List<dynamic>?>? preserve,

  /// Preserve Rules.
  final pulumi.Input<List<dynamic>?>? preserveRules,

  /// Redirect incompatible row settings when EnableSkipIncompatibleRow is true.
  final pulumi.Input<RedirectIncompatibleRowSettingsResponse?>?
  redirectIncompatibleRowSettings,

  /// Copy activity sink.
  required final pulumi.Input<dynamic> sink,

  /// Specify the fault tolerance for data consistency.
  final pulumi.Input<SkipErrorFileResponse?>? skipErrorFile,

  /// Copy activity source.
  required final pulumi.Input<dynamic> source,

  /// Specifies interim staging settings when EnableStaging is true.
  final pulumi.Input<StagingSettingsResponse?>? stagingSettings,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Copy activity translator. If not specified, tabular translator is used.
  final pulumi.Input<dynamic>? translator,

  /// Type of activity.
  /// Expected value is 'Copy'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,

  /// Whether to enable Data Consistency validation. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? validateDataConsistency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataIntegrationUnits': ?dataIntegrationUnits,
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
      'enableSkipIncompatibleRow': ?enableSkipIncompatibleRow,
      'enableStaging': ?enableStaging,
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'logSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LogSettingsResponse,
            Map<String, dynamic>
          >(logSettings, (value) => value.toMap()),
      'logStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LogStorageSettingsResponse,
            Map<String, dynamic>
          >(logStorageSettings, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parallelCopies': ?parallelCopies,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'preserve': ?preserve,
      'preserveRules': ?preserveRules,
      'redirectIncompatibleRowSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RedirectIncompatibleRowSettingsResponse,
            Map<String, dynamic>
          >(redirectIncompatibleRowSettings, (value) => value.toMap()),
      'sink': sink,
      'skipErrorFile':
          ?pulumi.Input.mapOptionalInputValue<
            SkipErrorFileResponse,
            Map<String, dynamic>
          >(skipErrorFile, (value) => value.toMap()),
      'source': source,
      'stagingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StagingSettingsResponse,
            Map<String, dynamic>
          >(stagingSettings, (value) => value.toMap()),
      'state': ?state,
      'translator': ?translator,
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
      'validateDataConsistency': ?validateDataConsistency,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataIntegrationUnits: pulumi.decodeOptionalInput(
        map['dataIntegrationUnits'],
        (value) => value,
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
      enableSkipIncompatibleRow: pulumi.decodeOptionalInput(
        map['enableSkipIncompatibleRow'],
        (value) => value,
      ),
      enableStaging: pulumi.decodeOptionalInput(
        map['enableStaging'],
        (value) => value,
      ),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) =>
            pulumi.decodeObjectList(value, DatasetReferenceResponse.fromMap),
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      logSettings: pulumi.decodeOptionalObjectInput(
        map['logSettings'],
        LogSettingsResponse.fromMap,
      ),
      logStorageSettings: pulumi.decodeOptionalObjectInput(
        map['logStorageSettings'],
        LogStorageSettingsResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) =>
            pulumi.decodeObjectList(value, DatasetReferenceResponse.fromMap),
      ),
      parallelCopies: pulumi.decodeOptionalInput(
        map['parallelCopies'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      preserve: pulumi.decodeOptionalInput(
        map['preserve'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      preserveRules: pulumi.decodeOptionalInput(
        map['preserveRules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      redirectIncompatibleRowSettings: pulumi.decodeOptionalObjectInput(
        map['redirectIncompatibleRowSettings'],
        RedirectIncompatibleRowSettingsResponse.fromMap,
      ),
      sink: pulumi.decodeInput(map['sink'], (value) => value),
      skipErrorFile: pulumi.decodeOptionalObjectInput(
        map['skipErrorFile'],
        SkipErrorFileResponse.fromMap,
      ),
      source: pulumi.decodeInput(map['source'], (value) => value),
      stagingSettings: pulumi.decodeOptionalObjectInput(
        map['stagingSettings'],
        StagingSettingsResponse.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      translator: pulumi.decodeOptionalInput(
        map['translator'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
      validateDataConsistency: pulumi.decodeOptionalInput(
        map['validateDataConsistency'],
        (value) => value,
      ),
    );
  }
}

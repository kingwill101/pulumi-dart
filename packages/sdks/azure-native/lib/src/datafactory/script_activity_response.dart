// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'linked_service_reference_response.dart';
import 'script_activity_script_block_response.dart';
import 'script_activity_type_properties_log_settings_response.dart';
import 'user_property_response.dart';

/// Script activity type.
class const ScriptActivityResponse({
  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Log settings of script activity.
  final pulumi.Input<ScriptActivityTypePropertiesLogSettingsResponse?>?
  logSettings,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Enable to retrieve result sets from multiple SQL statements and the number of rows affected by the DML statement. Supported connector: SnowflakeV2. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? returnMultistatementResult,

  /// ScriptBlock execution timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? scriptBlockExecutionTimeout,

  /// Array of script blocks. Type: array.
  final pulumi.Input<List<ScriptActivityScriptBlockResponse>?>? scripts,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Indicates whether to treat decimal values as strings to avoid value overflow issue. This option is enabled for SnowflakeV2 connector only. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? treatDecimalAsString,

  /// Type of activity.
  /// Expected value is 'Script'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'logSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ScriptActivityTypePropertiesLogSettingsResponse,
            Map<String, dynamic>
          >(logSettings, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'returnMultistatementResult': ?returnMultistatementResult,
      'scriptBlockExecutionTimeout': ?scriptBlockExecutionTimeout,
      'scripts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScriptActivityScriptBlockResponse>,
            List<Map<String, dynamic>>
          >(
            scripts,
            (value) =>
                pulumi.Input.encodeList<
                  ScriptActivityScriptBlockResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'treatDecimalAsString': ?treatDecimalAsString,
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
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      logSettings: pulumi.decodeOptionalObjectInput(
        map['logSettings'],
        ScriptActivityTypePropertiesLogSettingsResponse.fromMap,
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
      returnMultistatementResult: pulumi.decodeOptionalInput(
        map['returnMultistatementResult'],
        (value) => value,
      ),
      scriptBlockExecutionTimeout: pulumi.decodeOptionalInput(
        map['scriptBlockExecutionTimeout'],
        (value) => value,
      ),
      scripts: pulumi.decodeOptionalInput(
        map['scripts'],
        (value) => pulumi.decodeObjectList(
          value,
          ScriptActivityScriptBlockResponse.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      treatDecimalAsString: pulumi.decodeOptionalInput(
        map['treatDecimalAsString'],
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

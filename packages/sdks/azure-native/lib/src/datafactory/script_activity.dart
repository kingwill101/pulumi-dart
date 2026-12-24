// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'linked_service_reference.dart';
import 'script_activity_script_block.dart';
import 'script_activity_type_properties_log_settings.dart';
import 'user_property.dart';

/// Script activity type.
class const ScriptActivity({
  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// Log settings of script activity.
  final pulumi.Input<ScriptActivityTypePropertiesLogSettings?>? logSettings,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// Enable to retrieve result sets from multiple SQL statements and the number of rows affected by the DML statement. Supported connector: SnowflakeV2. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? returnMultistatementResult,

  /// ScriptBlock execution timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? scriptBlockExecutionTimeout,

  /// Array of script blocks. Type: array.
  final pulumi.Input<List<ScriptActivityScriptBlock>?>? scripts,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Indicates whether to treat decimal values as strings to avoid value overflow issue. This option is enabled for SnowflakeV2 connector only. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? treatDecimalAsString,

  /// Type of activity.
  /// Expected value is 'Script'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependency>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'logSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ScriptActivityTypePropertiesLogSettings,
            Map<String, dynamic>
          >(logSettings, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'returnMultistatementResult': ?returnMultistatementResult,
      'scriptBlockExecutionTimeout': ?scriptBlockExecutionTimeout,
      'scripts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScriptActivityScriptBlock>,
            List<Map<String, dynamic>>
          >(
            scripts,
            (value) =>
                pulumi.Input.encodeList<
                  ScriptActivityScriptBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'treatDecimalAsString': ?treatDecimalAsString,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProperty>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<UserProperty, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      logSettings: pulumi.decodeOptionalObjectInput(
        map['logSettings'],
        ScriptActivityTypePropertiesLogSettings.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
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
        (value) =>
            pulumi.decodeObjectList(value, ScriptActivityScriptBlock.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      treatDecimalAsString: pulumi.decodeOptionalInput(
        map['treatDecimalAsString'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}

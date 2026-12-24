// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'dataset_reference.dart';
import 'user_property.dart';

/// This activity verifies that an external resource exists.
class const ValidationActivity({
  /// Can be used if dataset points to a folder. If set to true, the folder must have at least one file. If set to false, the folder must be empty. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? childItems,

  /// Validation activity dataset reference.
  required final pulumi.Input<DatasetReference> dataset,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Can be used if dataset points to a file. The file must be greater than or equal in size to the value specified. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? minimumSize,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// A delay in seconds between validation attempts. If no value is specified, 10 seconds will be used as the default. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sleep,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Specifies the timeout for the activity to run. If there is no value specified, it takes the value of TimeSpan.FromDays(7) which is 1 week as default. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? timeout,

  /// Type of activity.
  /// Expected value is 'Validation'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childItems': ?childItems,
      'dataset':
          pulumi.Input.mapInputValue<DatasetReference, Map<String, dynamic>>(
            dataset,
            (value) => value.toMap(),
          ),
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
      'minimumSize': ?minimumSize,
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'sleep': ?sleep,
      'state': ?state,
      'timeout': ?timeout,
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
      childItems: pulumi.decodeOptionalInput(
        map['childItems'],
        (value) => value,
      ),
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        DatasetReference.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      minimumSize: pulumi.decodeOptionalInput(
        map['minimumSize'],
        (value) => value,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      sleep: pulumi.decodeOptionalInput(map['sleep'], (value) => value),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      timeout: pulumi.decodeOptionalInput(map['timeout'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}

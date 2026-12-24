// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'expression.dart';
import 'user_property.dart';

/// This activity is used for iterating over a collection and execute given activities.
class const ForEachActivity({
  /// List of activities to execute .
  required final pulumi.Input<List<dynamic>> activities,

  /// Batch count to be used for controlling the number of parallel execution (when isSequential is set to false).
  final pulumi.Input<int?>? batchCount,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Should the loop be executed in sequence or in parallel (max 50)
  final pulumi.Input<bool?>? isSequential,

  /// Collection to iterate.
  required final pulumi.Input<Expression> items,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Type of activity.
  /// Expected value is 'ForEach'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activities': activities,
      'batchCount': ?batchCount,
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
      'isSequential': ?isSequential,
      'items': pulumi.Input.mapInputValue<Expression, Map<String, dynamic>>(
        items,
        (value) => value.toMap(),
      ),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'state': ?state,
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
      activities: pulumi.decodeInput(
        map['activities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      batchCount: pulumi.decodeOptionalInput(
        map['batchCount'],
        pulumi.decodeInt,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isSequential: pulumi.decodeOptionalInput(
        map['isSequential'],
        pulumi.decodeBool,
      ),
      items: pulumi.decodeObjectInput(map['items'], Expression.fromMap),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_action.dart';

/// Task Option Properties
class TaskOption {
  /// Parallel worker numbers of the tasks
  final pulumi.Input<int?>? concurrency;

  /// Error action for the tasks
  final pulumi.Input<ErrorAction?>? errorAction;

  /// Creates a new [TaskOption].
  /// [concurrency] Parallel worker numbers of the tasks
  /// [errorAction] Error action for the tasks
  new({pulumi.Input<int?>? concurrency, this.errorAction})
    : concurrency = concurrency ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrency': ?concurrency,
      'errorAction':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorAction,
            Map<String, dynamic>
          >(errorAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrency: pulumi.decodeOptionalInput(
        map['concurrency'],
        pulumi.decodeInt,
      ),
      errorAction: pulumi.decodeOptionalObjectInput(
        map['errorAction'],
        ErrorAction.fromMap,
      ),
    );
  }
}

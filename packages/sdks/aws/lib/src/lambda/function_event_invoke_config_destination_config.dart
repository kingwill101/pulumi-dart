// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_event_invoke_config_destination_config_on_failure.dart';
import 'function_event_invoke_config_destination_config_on_success.dart';

class const FunctionEventInvokeConfigDestinationConfig({
  /// Configuration block with destination configuration for failed asynchronous invocations. See below.
  final pulumi.Input<FunctionEventInvokeConfigDestinationConfigOnFailure?>?
  onFailure,

  /// Configuration block with destination configuration for successful asynchronous invocations. See below.
  final pulumi.Input<FunctionEventInvokeConfigDestinationConfigOnSuccess?>?
  onSuccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onFailure':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionEventInvokeConfigDestinationConfigOnFailure,
            Map<String, dynamic>
          >(onFailure, (value) => value.toMap()),
      'onSuccess':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionEventInvokeConfigDestinationConfigOnSuccess,
            Map<String, dynamic>
          >(onSuccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onFailure: pulumi.decodeOptionalObjectInput(
        map['onFailure'],
        FunctionEventInvokeConfigDestinationConfigOnFailure.fromMap,
      ),
      onSuccess: pulumi.decodeOptionalObjectInput(
        map['onSuccess'],
        FunctionEventInvokeConfigDestinationConfigOnSuccess.fromMap,
      ),
    );
  }
}

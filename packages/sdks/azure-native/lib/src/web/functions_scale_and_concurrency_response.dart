// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'functions_always_ready_config_response.dart';
import 'functions_scale_and_concurrency_triggers_response.dart';

/// Scale and concurrency settings for the function app.
class const FunctionsScaleAndConcurrencyResponse({
  /// 'Always Ready' configuration for the function app.
  final pulumi.Input<List<FunctionsAlwaysReadyConfigResponse>?>? alwaysReady,

  /// Set the amount of memory allocated to each instance of the function app in MB. CPU and network bandwidth are allocated proportionally.
  final pulumi.Input<int?>? instanceMemoryMB,

  /// The maximum number of on demand instances per function group.
  final pulumi.Input<int?>? maximumInstanceCount,

  /// Scale and concurrency settings for the function app triggers.
  final pulumi.Input<FunctionsScaleAndConcurrencyTriggersResponse?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysReady':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionsAlwaysReadyConfigResponse>,
            List<Map<String, dynamic>>
          >(
            alwaysReady,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionsAlwaysReadyConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceMemoryMB': ?instanceMemoryMB,
      'maximumInstanceCount': ?maximumInstanceCount,
      'triggers':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsScaleAndConcurrencyTriggersResponse,
            Map<String, dynamic>
          >(triggers, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysReady: pulumi.decodeOptionalInput(
        map['alwaysReady'],
        (value) => pulumi.decodeObjectList(
          value,
          FunctionsAlwaysReadyConfigResponse.fromMap,
        ),
      ),
      instanceMemoryMB: pulumi.decodeOptionalInput(
        map['instanceMemoryMB'],
        pulumi.decodeInt,
      ),
      maximumInstanceCount: pulumi.decodeOptionalInput(
        map['maximumInstanceCount'],
        pulumi.decodeInt,
      ),
      triggers: pulumi.decodeOptionalObjectInput(
        map['triggers'],
        FunctionsScaleAndConcurrencyTriggersResponse.fromMap,
      ),
    );
  }
}

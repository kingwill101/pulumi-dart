// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_config_runtime_config_app_hub_workload.dart';
import 'insights_config_runtime_config_gke_workload.dart';

class const InsightsConfigRuntimeConfig({
  /// AppHubWorkload represents the App Hub Workload.
  /// Structure is documented below.
  final pulumi.Input<InsightsConfigRuntimeConfigAppHubWorkload?>?
  appHubWorkload,

  /// GKEWorkload represents the Google Kubernetes Engine runtime.
  /// Structure is documented below.
  final pulumi.Input<InsightsConfigRuntimeConfigGkeWorkload?>? gkeWorkload,

  /// (Output)
  /// The state of the Runtime.
  /// Possible values:
  /// STATE_UNSPECIFIED
  /// LINKED
  /// UNLINKED
  final pulumi.Input<String?>? state,

  /// The URI of the runtime configuration.
  /// For GKE, this is the cluster name.
  /// For Cloud Run, this is the service name.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appHubWorkload':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsConfigRuntimeConfigAppHubWorkload,
            Map<String, dynamic>
          >(appHubWorkload, (value) => value.toMap()),
      'gkeWorkload':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsConfigRuntimeConfigGkeWorkload,
            Map<String, dynamic>
          >(gkeWorkload, (value) => value.toMap()),
      'state': ?state,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appHubWorkload: pulumi.decodeOptionalObjectInput(
        map['appHubWorkload'],
        InsightsConfigRuntimeConfigAppHubWorkload.fromMap,
      ),
      gkeWorkload: pulumi.decodeOptionalObjectInput(
        map['gkeWorkload'],
        InsightsConfigRuntimeConfigGkeWorkload.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}

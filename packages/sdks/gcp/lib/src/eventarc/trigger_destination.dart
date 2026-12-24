// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_destination_cloud_run_service.dart';
import 'trigger_destination_gke.dart';
import 'trigger_destination_http_endpoint.dart';
import 'trigger_destination_network_config.dart';

class const TriggerDestination({
  /// (Output)
  /// The Cloud Function resource name. Only Cloud Functions V2 is supported. Format projects/{project}/locations/{location}/functions/{function} This is a read-only field. [WARNING] Creating Cloud Functions V2 triggers is only supported via the Cloud Functions product. An error will be returned if the user sets this value.
  final pulumi.Input<String?>? cloudFunction,

  /// Cloud Run fully-managed service that receives the events. The service should be running in the same project of the trigger.
  /// Structure is documented below.
  final pulumi.Input<TriggerDestinationCloudRunService?>? cloudRunService,

  /// A GKE service capable of receiving events. The service should be running in the same project as the trigger.
  /// Structure is documented below.
  final pulumi.Input<TriggerDestinationGke?>? gke,

  /// An HTTP endpoint destination described by an URI.
  /// Structure is documented below.
  final pulumi.Input<TriggerDestinationHttpEndpoint?>? httpEndpoint,

  /// Optional. Network config is used to configure how Eventarc resolves and connect to a destination. This should only be used with HttpEndpoint destination type.
  /// Structure is documented below.
  final pulumi.Input<TriggerDestinationNetworkConfig?>? networkConfig,

  /// The resource name of the Workflow whose Executions are triggered by the events. The Workflow resource should be deployed in the same project as the trigger. Format: `projects/{project}/locations/{location}/workflows/{workflow}`
  final pulumi.Input<String?>? workflow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudFunction': ?cloudFunction,
      'cloudRunService':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerDestinationCloudRunService,
            Map<String, dynamic>
          >(cloudRunService, (value) => value.toMap()),
      'gke':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerDestinationGke,
            Map<String, dynamic>
          >(gke, (value) => value.toMap()),
      'httpEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerDestinationHttpEndpoint,
            Map<String, dynamic>
          >(httpEndpoint, (value) => value.toMap()),
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerDestinationNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'workflow': ?workflow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudFunction: pulumi.decodeOptionalInput(
        map['cloudFunction'],
        pulumi.decodeString,
      ),
      cloudRunService: pulumi.decodeOptionalObjectInput(
        map['cloudRunService'],
        TriggerDestinationCloudRunService.fromMap,
      ),
      gke: pulumi.decodeOptionalObjectInput(
        map['gke'],
        TriggerDestinationGke.fromMap,
      ),
      httpEndpoint: pulumi.decodeOptionalObjectInput(
        map['httpEndpoint'],
        TriggerDestinationHttpEndpoint.fromMap,
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        TriggerDestinationNetworkConfig.fromMap,
      ),
      workflow: pulumi.decodeOptionalInput(
        map['workflow'],
        pulumi.decodeString,
      ),
    );
  }
}

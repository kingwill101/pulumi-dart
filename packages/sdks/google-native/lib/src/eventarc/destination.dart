// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run.dart';
import 'gke.dart';
import 'http_endpoint.dart';
import 'network_config.dart';

/// Represents a target of an invocation over HTTP.
class const Destination({
  /// The Cloud Function resource name. Cloud Functions V1 and V2 are supported. Format: `projects/{project}/locations/{location}/functions/{function}` This is a read-only field. Creating Cloud Functions V1/V2 triggers is only supported via the Cloud Functions product. An error will be returned if the user sets this value.
  final pulumi.Input<String?>? cloudFunction,

  /// Cloud Run fully-managed resource that receives the events. The resource should be in the same project as the trigger.
  final pulumi.Input<CloudRun?>? cloudRun,

  /// A GKE service capable of receiving events. The service should be running in the same project as the trigger.
  final pulumi.Input<GKE?>? gke,

  /// An HTTP endpoint destination described by an URI.
  final pulumi.Input<HttpEndpoint?>? httpEndpoint,

  /// Optional. Network config is used to configure how Eventarc resolves and connect to a destination. This should only be used with HttpEndpoint destination type.
  final pulumi.Input<NetworkConfig?>? networkConfig,

  /// The resource name of the Workflow whose Executions are triggered by the events. The Workflow resource should be deployed in the same project as the trigger. Format: `projects/{project}/locations/{location}/workflows/{workflow}`
  final pulumi.Input<String?>? workflow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudFunction': ?cloudFunction,
      'cloudRun':
          ?pulumi.Input.mapOptionalInputValue<CloudRun, Map<String, dynamic>>(
            cloudRun,
            (value) => value.toMap(),
          ),
      'gke': ?pulumi.Input.mapOptionalInputValue<GKE, Map<String, dynamic>>(
        gke,
        (value) => value.toMap(),
      ),
      'httpEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            HttpEndpoint,
            Map<String, dynamic>
          >(httpEndpoint, (value) => value.toMap()),
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfig,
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
      cloudRun: pulumi.decodeOptionalObjectInput(
        map['cloudRun'],
        CloudRun.fromMap,
      ),
      gke: pulumi.decodeOptionalObjectInput(map['gke'], GKE.fromMap),
      httpEndpoint: pulumi.decodeOptionalObjectInput(
        map['httpEndpoint'],
        HttpEndpoint.fromMap,
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NetworkConfig.fromMap,
      ),
      workflow: pulumi.decodeOptionalInput(
        map['workflow'],
        pulumi.decodeString,
      ),
    );
  }
}

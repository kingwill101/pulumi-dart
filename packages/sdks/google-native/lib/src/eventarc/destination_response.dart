// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_run_response.dart';
import 'gkeresponse.dart';
import 'http_endpoint_response.dart';
import 'network_config_response.dart';

/// Represents a target of an invocation over HTTP.
class const DestinationResponse({
  /// The Cloud Function resource name. Cloud Functions V1 and V2 are supported. Format: `projects/{project}/locations/{location}/functions/{function}` This is a read-only field. Creating Cloud Functions V1/V2 triggers is only supported via the Cloud Functions product. An error will be returned if the user sets this value.
  required final pulumi.Input<String> cloudFunction,

  /// Cloud Run fully-managed resource that receives the events. The resource should be in the same project as the trigger.
  required final pulumi.Input<CloudRunResponse> cloudRun,

  /// A GKE service capable of receiving events. The service should be running in the same project as the trigger.
  required final pulumi.Input<GKEResponse> gke,

  /// An HTTP endpoint destination described by an URI.
  required final pulumi.Input<HttpEndpointResponse> httpEndpoint,

  /// Optional. Network config is used to configure how Eventarc resolves and connect to a destination. This should only be used with HttpEndpoint destination type.
  required final pulumi.Input<NetworkConfigResponse> networkConfig,

  /// The resource name of the Workflow whose Executions are triggered by the events. The Workflow resource should be deployed in the same project as the trigger. Format: `projects/{project}/locations/{location}/workflows/{workflow}`
  required final pulumi.Input<String> workflow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudFunction': cloudFunction,
      'cloudRun':
          pulumi.Input.mapInputValue<CloudRunResponse, Map<String, dynamic>>(
            cloudRun,
            (value) => value.toMap(),
          ),
      'gke': pulumi.Input.mapInputValue<GKEResponse, Map<String, dynamic>>(
        gke,
        (value) => value.toMap(),
      ),
      'httpEndpoint':
          pulumi.Input.mapInputValue<
            HttpEndpointResponse,
            Map<String, dynamic>
          >(httpEndpoint, (value) => value.toMap()),
      'networkConfig':
          pulumi.Input.mapInputValue<
            NetworkConfigResponse,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'workflow': workflow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudFunction: pulumi.decodeInput(
        map['cloudFunction'],
        pulumi.decodeString,
      ),
      cloudRun: pulumi.decodeObjectInput(
        map['cloudRun'],
        CloudRunResponse.fromMap,
      ),
      gke: pulumi.decodeObjectInput(map['gke'], GKEResponse.fromMap),
      httpEndpoint: pulumi.decodeObjectInput(
        map['httpEndpoint'],
        HttpEndpointResponse.fromMap,
      ),
      networkConfig: pulumi.decodeObjectInput(
        map['networkConfig'],
        NetworkConfigResponse.fromMap,
      ),
      workflow: pulumi.decodeInput(map['workflow'], pulumi.decodeString),
    );
  }
}

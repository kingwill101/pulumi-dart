// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// A load balancer probe.
class const ProbeResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The interval, in seconds, for how frequently to probe the endpoint for health status. Typically, the interval is slightly less than half the allocated timeout period (in seconds) which allows two full probes before taking the instance out of rotation. The default value is 15, the minimum value is 5.
  final pulumi.Input<int?>? intervalInSeconds,

  /// The load balancer rules that use this probe.
  required final pulumi.Input<List<SubResourceResponse>> loadBalancingRules,

  /// The name of the resource that is unique within the set of probes used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Determines how new connections are handled by the load balancer when all backend instances are probed down.
  final pulumi.Input<String?>? noHealthyBackendsBehavior,

  /// The number of probes where if no response, will result in stopping further traffic from being delivered to the endpoint. This values allows endpoints to be taken out of rotation faster or slower than the typical times used in Azure.
  final pulumi.Input<int?>? numberOfProbes,

  /// The port for communicating the probe. Possible values range from 1 to 65535, inclusive.
  required final pulumi.Input<int> port,

  /// The number of consecutive successful or failed probes in order to allow or deny traffic from being delivered to this endpoint. After failing the number of consecutive probes equal to this value, the endpoint will be taken out of rotation and require the same number of successful consecutive probes to be placed back in rotation.
  final pulumi.Input<int?>? probeThreshold,

  /// The protocol of the end point. If 'Tcp' is specified, a received ACK is required for the probe to be successful. If 'Http' or 'Https' is specified, a 200 OK response from the specifies URI is required for the probe to be successful.
  required final pulumi.Input<String> protocol,

  /// The provisioning state of the probe resource.
  required final pulumi.Input<String> provisioningState,

  /// The URI used for requesting health status from the VM. Path is required if a protocol is set to http. Otherwise, it is not allowed. There is no default value.
  final pulumi.Input<String?>? requestPath,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'intervalInSeconds': ?intervalInSeconds,
      'loadBalancingRules':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancingRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'noHealthyBackendsBehavior': ?noHealthyBackendsBehavior,
      'numberOfProbes': ?numberOfProbes,
      'port': port,
      'probeThreshold': ?probeThreshold,
      'protocol': protocol,
      'provisioningState': provisioningState,
      'requestPath': ?requestPath,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      loadBalancingRules: pulumi.decodeInput(
        map['loadBalancingRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      noHealthyBackendsBehavior: pulumi.decodeOptionalInput(
        map['noHealthyBackendsBehavior'],
        pulumi.decodeString,
      ),
      numberOfProbes: pulumi.decodeOptionalInput(
        map['numberOfProbes'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      probeThreshold: pulumi.decodeOptionalInput(
        map['probeThreshold'],
        pulumi.decodeInt,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requestPath: pulumi.decodeOptionalInput(
        map['requestPath'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

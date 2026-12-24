// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Probe resources.
class const ProbeState({
  /// The interval, in seconds between probes to the backend endpoint for health status. The default value is 15, the minimum value is 5.
  final pulumi.Input<int?>? intervalInSeconds,
  final pulumi.Input<List<String>?>? loadBalancerRules,

  /// The ID of the LoadBalancer in which to create the Probe. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? loadbalancerId,

  /// Specifies the name of the Probe. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The number of failed probe attempts after which the backend endpoint is removed from rotation. Default to `2`. NumberOfProbes multiplied by intervalInSeconds value must be greater or equal to 10.Endpoints are returned to rotation when at least one probe is successful.
  final pulumi.Input<int?>? numberOfProbes,

  /// Port on which the Probe queries the backend endpoint. Possible values range from 1 to 65535, inclusive.
  final pulumi.Input<int?>? port,

  /// The number of consecutive successful or failed probes that allow or deny traffic to this endpoint. Possible values range from `1` to `100`. The default value is `1`.
  final pulumi.Input<int?>? probeThreshold,

  /// Specifies the protocol of the end point. Possible values are `Http`, `Https` or `Tcp`. If TCP is specified, a received ACK is required for the probe to be successful. If HTTP is specified, a 200 OK response from the specified URI is required for the probe to be successful. Defaults to `Tcp`.
  final pulumi.Input<String?>? protocol,

  /// The URI used for requesting health status from the backend endpoint. Required if protocol is set to `Http` or `Https`. Otherwise, it is not allowed.
  final pulumi.Input<String?>? requestPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intervalInSeconds': ?intervalInSeconds,
      'loadBalancerRules': ?loadBalancerRules,
      'loadbalancerId': ?loadbalancerId,
      'name': ?name,
      'numberOfProbes': ?numberOfProbes,
      'port': ?port,
      'probeThreshold': ?probeThreshold,
      'protocol': ?protocol,
      'requestPath': ?requestPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intervalInSeconds: pulumi.decodeOptionalInput(
        map['intervalInSeconds'],
        pulumi.decodeInt,
      ),
      loadBalancerRules: pulumi.decodeOptionalInput(
        map['loadBalancerRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadbalancerId: pulumi.decodeOptionalInput(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numberOfProbes: pulumi.decodeOptionalInput(
        map['numberOfProbes'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      probeThreshold: pulumi.decodeOptionalInput(
        map['probeThreshold'],
        pulumi.decodeInt,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      requestPath: pulumi.decodeOptionalInput(
        map['requestPath'],
        pulumi.decodeString,
      ),
    );
  }
}

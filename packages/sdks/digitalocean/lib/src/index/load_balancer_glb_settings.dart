// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_glb_settings_cdn.dart';

class const LoadBalancerGlbSettings({
  /// CDN configuration supporting the following:
  final pulumi.Input<LoadBalancerGlbSettingsCdn?>? cdn,

  /// fail-over threshold
  final pulumi.Input<int?>? failoverThreshold,

  /// region priority map
  final pulumi.Input<Map<String, int>?>? regionPriorities,

  /// An integer representing the port on the backend Droplets to which the Load Balancer will send traffic. The possible values are: `80` for `http` and `443` for `https`.
  required final pulumi.Input<int> targetPort,

  /// The protocol used for traffic from the Load Balancer to the backend Droplets. The possible values are: `http` and `https`.
  required final pulumi.Input<String> targetProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdn':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerGlbSettingsCdn,
            Map<String, dynamic>
          >(cdn, (value) => value.toMap()),
      'failoverThreshold': ?failoverThreshold,
      'regionPriorities': ?regionPriorities,
      'targetPort': targetPort,
      'targetProtocol': targetProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdn: pulumi.decodeOptionalObjectInput(
        map['cdn'],
        LoadBalancerGlbSettingsCdn.fromMap,
      ),
      failoverThreshold: pulumi.decodeOptionalInput(
        map['failoverThreshold'],
        pulumi.decodeInt,
      ),
      regionPriorities: pulumi.decodeOptionalInput(
        map['regionPriorities'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      targetPort: pulumi.decodeInput(map['targetPort'], pulumi.decodeInt),
      targetProtocol: pulumi.decodeInput(
        map['targetProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}

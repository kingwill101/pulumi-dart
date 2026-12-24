// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_load_balancer_glb_setting_cdn.dart';

class const GetLoadBalancerGlbSetting({
  /// CDN specific configurations
  required final pulumi.Input<List<GetLoadBalancerGlbSettingCdn>> cdns,

  /// fail-over threshold
  required final pulumi.Input<int> failoverThreshold,

  /// region priority map
  required final pulumi.Input<Map<String, int>> regionPriorities,

  /// target port rules
  required final pulumi.Input<int> targetPort,

  /// target protocol rules
  required final pulumi.Input<String> targetProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdns':
          pulumi.Input.mapInputValue<
            List<GetLoadBalancerGlbSettingCdn>,
            List<Map<String, dynamic>>
          >(
            cdns,
            (value) =>
                pulumi.Input.encodeList<
                  GetLoadBalancerGlbSettingCdn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failoverThreshold': failoverThreshold,
      'regionPriorities': regionPriorities,
      'targetPort': targetPort,
      'targetProtocol': targetProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdns: pulumi.decodeInput(
        map['cdns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLoadBalancerGlbSettingCdn.fromMap,
        ),
      ),
      failoverThreshold: pulumi.decodeInput(
        map['failoverThreshold'],
        pulumi.decodeInt,
      ),
      regionPriorities: pulumi.decodeInput(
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

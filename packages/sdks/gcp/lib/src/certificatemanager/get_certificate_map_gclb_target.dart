// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_map_gclb_target_ip_config.dart';

class const GetCertificateMapGclbTarget({
  /// An IP configuration where this Certificate Map is serving
  required final pulumi.Input<List<GetCertificateMapGclbTargetIpConfig>>
  ipConfigs,

  /// Proxy name must be in the format projects/*/locations/*/targetHttpsProxies/*.
  /// This field is part of a union field 'target_proxy': Only one of 'targetHttpsProxy' or
  /// 'targetSslProxy' may be set.
  required final pulumi.Input<String> targetHttpsProxy,

  /// Proxy name must be in the format projects/*/locations/*/targetSslProxies/*.
  /// This field is part of a union field 'target_proxy': Only one of 'targetHttpsProxy' or
  /// 'targetSslProxy' may be set.
  required final pulumi.Input<String> targetSslProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipConfigs':
          pulumi.Input.mapInputValue<
            List<GetCertificateMapGclbTargetIpConfig>,
            List<Map<String, dynamic>>
          >(
            ipConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetCertificateMapGclbTargetIpConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetHttpsProxy': targetHttpsProxy,
      'targetSslProxy': targetSslProxy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipConfigs: pulumi.decodeInput(
        map['ipConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCertificateMapGclbTargetIpConfig.fromMap,
        ),
      ),
      targetHttpsProxy: pulumi.decodeInput(
        map['targetHttpsProxy'],
        pulumi.decodeString,
      ),
      targetSslProxy: pulumi.decodeInput(
        map['targetSslProxy'],
        pulumi.decodeString,
      ),
    );
  }
}

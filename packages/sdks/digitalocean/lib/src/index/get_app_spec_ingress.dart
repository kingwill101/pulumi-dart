// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_ingress_rule.dart';
import 'get_app_spec_ingress_secure_header.dart';

class const GetAppSpecIngress({
  /// The type of the alert to configure. Component app alert policies can be: `CPU_UTILIZATION`, `MEM_UTILIZATION`, or `RESTART_COUNT`.
  final pulumi.Input<List<GetAppSpecIngressRule>?>? rules,
  final pulumi.Input<GetAppSpecIngressSecureHeader?>? secureHeader,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecIngressRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecIngressRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secureHeader':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecIngressSecureHeader,
            Map<String, dynamic>
          >(secureHeader, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppSpecIngressRule.fromMap),
      ),
      secureHeader: pulumi.decodeOptionalObjectInput(
        map['secureHeader'],
        GetAppSpecIngressSecureHeader.fromMap,
      ),
    );
  }
}

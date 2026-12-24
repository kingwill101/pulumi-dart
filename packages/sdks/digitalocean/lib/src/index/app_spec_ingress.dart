// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_ingress_rule.dart';
import 'app_spec_ingress_secure_header.dart';

class const AppSpecIngress({
  /// Rules for configuring HTTP ingress for component routes, CORS, rewrites, and redirects.
  final pulumi.Input<List<AppSpecIngressRule>?>? rules,
  final pulumi.Input<AppSpecIngressSecureHeader?>? secureHeader,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecIngressRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecIngressRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secureHeader':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecIngressSecureHeader,
            Map<String, dynamic>
          >(secureHeader, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, AppSpecIngressRule.fromMap),
      ),
      secureHeader: pulumi.decodeOptionalObjectInput(
        map['secureHeader'],
        AppSpecIngressSecureHeader.fromMap,
      ),
    );
  }
}

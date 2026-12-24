// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_ingress_rule_match_authority.dart';
import 'get_app_spec_ingress_rule_match_path.dart';

class const GetAppSpecIngressRuleMatch({
  final pulumi.Input<GetAppSpecIngressRuleMatchAuthority?>? authority,

  /// Paths must start with `/` and must be unique within the app.
  final pulumi.Input<GetAppSpecIngressRuleMatchPath?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authority':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecIngressRuleMatchAuthority,
            Map<String, dynamic>
          >(authority, (value) => value.toMap()),
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecIngressRuleMatchPath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authority: pulumi.decodeOptionalObjectInput(
        map['authority'],
        GetAppSpecIngressRuleMatchAuthority.fromMap,
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        GetAppSpecIngressRuleMatchPath.fromMap,
      ),
    );
  }
}

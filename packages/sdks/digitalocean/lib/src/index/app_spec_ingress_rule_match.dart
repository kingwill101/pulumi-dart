// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_ingress_rule_match_authority.dart';
import 'app_spec_ingress_rule_match_path.dart';

class const AppSpecIngressRuleMatch({
  /// The authority (domain) to match on.
  final pulumi.Input<AppSpecIngressRuleMatchAuthority?>? authority,

  /// The path to match on.
  final pulumi.Input<AppSpecIngressRuleMatchPath?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authority':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecIngressRuleMatchAuthority,
            Map<String, dynamic>
          >(authority, (value) => value.toMap()),
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecIngressRuleMatchPath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authority: pulumi.decodeOptionalObjectInput(
        map['authority'],
        AppSpecIngressRuleMatchAuthority.fromMap,
      ),
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        AppSpecIngressRuleMatchPath.fromMap,
      ),
    );
  }
}

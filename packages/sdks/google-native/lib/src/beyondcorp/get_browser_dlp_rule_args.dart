// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_beyondcorp_v1alpha_get_browser_dlp_rule_args_doc}
/// Arguments for getBrowserDlpRule.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1alpha_get_browser_dlp_rule_args_doc}
class const GetBrowserDlpRuleArgs({
  required final pulumi.Input<String> browserDlpRuleId,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> partnerTenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'browserDlpRuleId': browserDlpRuleId,
      'organizationId': organizationId,
      'partnerTenantId': partnerTenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      browserDlpRuleId: pulumi.decodeInput(
        map['browserDlpRuleId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      partnerTenantId: pulumi.decodeInput(
        map['partnerTenantId'],
        pulumi.decodeString,
      ),
    );
  }
}

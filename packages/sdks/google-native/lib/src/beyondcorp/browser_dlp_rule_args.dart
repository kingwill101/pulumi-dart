// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_partnerservices_v1alpha_group.dart';
import 'google_cloud_beyondcorp_partnerservices_v1alpha_rule_setting.dart';

/// {@template pulumi_beyondcorp_v1alpha_browser_dlp_rule_args_doc}
/// The set of arguments for BrowserDlpRule.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1alpha_browser_dlp_rule_args_doc}
class const BrowserDlpRuleArgs({
  /// The group to which this Rule should be applied to.
  required final pulumi.Input<GoogleCloudBeyondcorpPartnerservicesV1alphaGroup>
  group,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> partnerTenantId,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// The policy settings to apply.
  required final pulumi.Input<
    GoogleCloudBeyondcorpPartnerservicesV1alphaRuleSetting
  >
  ruleSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group':
          pulumi.Input.mapInputValue<
            GoogleCloudBeyondcorpPartnerservicesV1alphaGroup,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'organizationId': organizationId,
      'partnerTenantId': partnerTenantId,
      'requestId': ?requestId,
      'ruleSetting':
          pulumi.Input.mapInputValue<
            GoogleCloudBeyondcorpPartnerservicesV1alphaRuleSetting,
            Map<String, dynamic>
          >(ruleSetting, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeObjectInput(
        map['group'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaGroup.fromMap,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      partnerTenantId: pulumi.decodeInput(
        map['partnerTenantId'],
        pulumi.decodeString,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      ruleSetting: pulumi.decodeObjectInput(
        map['ruleSetting'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaRuleSetting.fromMap,
      ),
    );
  }
}

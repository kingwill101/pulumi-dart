// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_partnerservices_v1alpha_group_response.dart';
import 'google_cloud_beyondcorp_partnerservices_v1alpha_rule_setting_response.dart';

/// Result data returned by getBrowserDlpRule.
class const GetBrowserDlpRuleResult({
  /// The group to which this Rule should be applied to.
  final GoogleCloudBeyondcorpPartnerservicesV1alphaGroupResponse? group,

  /// Unique resource name. The name is ignored when creating BrowserDlpRule.
  final String? name,

  /// The policy settings to apply.
  final GoogleCloudBeyondcorpPartnerservicesV1alphaRuleSettingResponse?
  ruleSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group?.toMap(),
      'name': ?name,
      'ruleSetting': ?ruleSetting?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeNullableObject(
        map['group'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaGroupResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ruleSetting: pulumi.decodeNullableObject(
        map['ruleSetting'],
        GoogleCloudBeyondcorpPartnerservicesV1alphaRuleSettingResponse.fromMap,
      ),
    );
  }
}

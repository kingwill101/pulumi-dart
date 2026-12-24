// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityProfileWildfireAnalysisProfileWildfireInlineCloudAnalysisRuleCustomFileTypes({
  /// The file types to match for a rule. For allowed values, see [API docs](https://docs.cloud.google.com/firewall/docs/reference/network-security/rest/v1beta1/organizations.locations.securityProfiles#wildfireinlinecloudanalysisrule).
  required final pulumi.Input<List<String>> fileTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileTypes': fileTypes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileTypes: pulumi.decodeInput(
        map['fileTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

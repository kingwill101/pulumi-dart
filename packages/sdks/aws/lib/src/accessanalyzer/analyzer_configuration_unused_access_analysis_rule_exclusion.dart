// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalyzerConfigurationUnusedAccessAnalysisRuleExclusion({
  /// List of AWS account IDs to apply to the analysis rule criteria. The accounts cannot include the organization analyzer owner account. Account IDs can only be applied to the analysis rule criteria for organization-level analyzers.
  final pulumi.Input<List<String>?>? accountIds,

  /// List of key-value pairs for resource tags to exclude from the analysis.
  final pulumi.Input<List<Map<String, String>>?>? resourceTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountIds': ?accountIds,
      'resourceTags': ?resourceTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountIds: pulumi.decodeOptionalInput(
        map['accountIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
  }
}

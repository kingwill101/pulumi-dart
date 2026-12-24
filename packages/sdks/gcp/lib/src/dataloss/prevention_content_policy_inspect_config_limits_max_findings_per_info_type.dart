// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_limits_max_findings_per_info_type_info_type.dart';

class const PreventionContentPolicyInspectConfigLimitsMaxFindingsPerInfoType({
  /// Type of information the findings limit applies to. Only one limit per infoType should be provided. If InfoTypeLimit does
  /// not have an infoType, the DLP API applies the limit against all infoTypes that are found but not
  /// specified in another InfoTypeLimit.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionContentPolicyInspectConfigLimitsMaxFindingsPerInfoTypeInfoType?
  >?
  infoType,

  /// Max findings limit for the given infoType.
  required final pulumi.Input<int> maxFindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infoType':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyInspectConfigLimitsMaxFindingsPerInfoTypeInfoType,
            Map<String, dynamic>
          >(infoType, (value) => value.toMap()),
      'maxFindings': maxFindings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoType: pulumi.decodeOptionalObjectInput(
        map['infoType'],
        PreventionContentPolicyInspectConfigLimitsMaxFindingsPerInfoTypeInfoType
            .fromMap,
      ),
      maxFindings: pulumi.decodeInput(map['maxFindings'], pulumi.decodeInt),
    );
  }
}

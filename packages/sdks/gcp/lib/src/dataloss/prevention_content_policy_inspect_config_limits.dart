// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_inspect_config_limits_max_findings_per_info_type.dart';

class const PreventionContentPolicyInspectConfigLimits({
  /// Configuration of findings limit given for specified infoTypes.
  /// Structure is documented below.
  final pulumi.Input<
    List<PreventionContentPolicyInspectConfigLimitsMaxFindingsPerInfoType>?
  >?
  maxFindingsPerInfoTypes,

  /// Max number of findings that will be returned for each item scanned. The maximum returned is 2000.
  required final pulumi.Input<int> maxFindingsPerItem,

  /// Max number of findings that will be returned per request/job. The maximum returned is 2000.
  required final pulumi.Input<int> maxFindingsPerRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxFindingsPerInfoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionContentPolicyInspectConfigLimitsMaxFindingsPerInfoType
            >,
            List<Map<String, dynamic>>
          >(
            maxFindingsPerInfoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionContentPolicyInspectConfigLimitsMaxFindingsPerInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxFindingsPerItem': maxFindingsPerItem,
      'maxFindingsPerRequest': maxFindingsPerRequest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxFindingsPerInfoTypes: pulumi.decodeOptionalInput(
        map['maxFindingsPerInfoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionContentPolicyInspectConfigLimitsMaxFindingsPerInfoType
              .fromMap,
        ),
      ),
      maxFindingsPerItem: pulumi.decodeInput(
        map['maxFindingsPerItem'],
        pulumi.decodeInt,
      ),
      maxFindingsPerRequest: pulumi.decodeInput(
        map['maxFindingsPerRequest'],
        pulumi.decodeInt,
      ),
    );
  }
}

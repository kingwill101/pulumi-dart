// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionJobTriggerInspectJobInspectConfigRuleSetRuleExclusionRuleExcludeByHotwordHotwordRegex({
  /// The index of the submatch to extract as findings. When not specified,
  /// the entire match is returned. No more than 3 may be included.
  final pulumi.Input<List<int>?>? groupIndexes,

  /// Pattern defining the regular expression. Its syntax
  /// (https://github.com/google/re2/wiki/Syntax) can be found under the google/re2 repository on GitHub.
  final pulumi.Input<String?>? pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIndexes': ?groupIndexes,
      'pattern': ?pattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIndexes: pulumi.decodeOptionalInput(
        map['groupIndexes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionJobTriggerInspectJobInspectConfigRuleSetRuleExclusionRuleExcludeByHotwordProximity({
  /// Number of characters after the finding to consider. Either this or windowBefore must be specified
  final pulumi.Input<int?>? windowAfter,

  /// Number of characters before the finding to consider. Either this or windowAfter must be specified
  final pulumi.Input<int?>? windowBefore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'windowAfter': ?windowAfter,
      'windowBefore': ?windowBefore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      windowAfter: pulumi.decodeOptionalInput(
        map['windowAfter'],
        pulumi.decodeInt,
      ),
      windowBefore: pulumi.decodeOptionalInput(
        map['windowBefore'],
        pulumi.decodeInt,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionInspectTemplateInspectConfigRuleSetRuleExclusionRuleExcludeByHotwordProximity({
  /// Number of characters after the finding to consider.
  final pulumi.Input<int?>? windowAfter,

  /// Number of characters before the finding to consider.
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

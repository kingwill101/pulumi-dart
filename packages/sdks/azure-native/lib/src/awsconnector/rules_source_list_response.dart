// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of RulesSourceList
class const RulesSourceListResponse({
  /// Property generatedRulesType
  final pulumi.Input<String?>? generatedRulesType,

  /// Property targetTypes
  final pulumi.Input<List<String>?>? targetTypes,

  /// Property targets
  final pulumi.Input<List<String>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generatedRulesType': ?generatedRulesType,
      'targetTypes': ?targetTypes,
      'targets': ?targets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generatedRulesType: pulumi.decodeOptionalInput(
        map['generatedRulesType'],
        pulumi.decodeString,
      ),
      targetTypes: pulumi.decodeOptionalInput(
        map['targetTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

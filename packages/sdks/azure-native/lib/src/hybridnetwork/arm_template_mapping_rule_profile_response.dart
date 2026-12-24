// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Template mapping rule profile
class const ArmTemplateMappingRuleProfileResponse({
  /// List of template parameters.
  final pulumi.Input<String?>? templateParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'templateParameters': ?templateParameters};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      templateParameters: pulumi.decodeOptionalInput(
        map['templateParameters'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TBD. Relevant only for rules of the kind LogAlert.
class const RuleResolveConfigurationResponse({
  /// The flag that indicates whether or not to auto resolve a fired alert.
  final pulumi.Input<bool?>? autoResolved,

  /// The duration a rule must evaluate as healthy before the fired alert is automatically resolved represented in ISO 8601 duration format.
  final pulumi.Input<String?>? timeToResolve,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoResolved': ?autoResolved,
      'timeToResolve': ?timeToResolve,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoResolved: pulumi.decodeOptionalInput(
        map['autoResolved'],
        pulumi.decodeBool,
      ),
      timeToResolve: pulumi.decodeOptionalInput(
        map['timeToResolve'],
        pulumi.decodeString,
      ),
    );
  }
}

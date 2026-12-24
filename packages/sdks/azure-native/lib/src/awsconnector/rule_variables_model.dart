// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipset.dart';

/// Definition of RuleVariables
class const RuleVariablesModel({
  /// Property ruleVariables
  final pulumi.Input<Map<String, IPSet>?>? ruleVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleVariables':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, IPSet>,
            Map<String, Map<String, dynamic>>
          >(
            ruleVariables,
            (value) =>
                pulumi.Input.encodeMapValues<IPSet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleVariables: pulumi.decodeOptionalInput(
        map['ruleVariables'],
        (value) => pulumi.decodeObjectMap(value, IPSet.fromMap),
      ),
    );
  }
}

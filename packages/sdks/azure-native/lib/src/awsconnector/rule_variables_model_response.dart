// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipset_response.dart';

/// Definition of RuleVariables
class const RuleVariablesModelResponse({
  /// Property ruleVariables
  final pulumi.Input<Map<String, IPSetResponse>?>? ruleVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleVariables':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, IPSetResponse>,
            Map<String, Map<String, dynamic>>
          >(
            ruleVariables,
            (value) =>
                pulumi.Input.encodeMapValues<
                  IPSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleVariables: pulumi.decodeOptionalInput(
        map['ruleVariables'],
        (value) => pulumi.decodeObjectMap(value, IPSetResponse.fromMap),
      ),
    );
  }
}

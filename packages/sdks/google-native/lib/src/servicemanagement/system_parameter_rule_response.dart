// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_parameter_response.dart';

/// Define a system parameter rule mapping system parameter definitions to methods.
class const SystemParameterRuleResponse({
  /// Define parameters. Multiple names may be defined for a parameter. For a given method call, only one of them should be used. If multiple names are used the behavior is implementation-dependent. If none of the specified names are present the behavior is parameter-dependent.
  required final pulumi.Input<List<SystemParameterResponse>> parameters,

  /// Selects the methods to which this rule applies. Use '*' to indicate all methods in all APIs. Refer to selector for syntax details.
  required final pulumi.Input<String> selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            List<SystemParameterResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  SystemParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selector': selector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, SystemParameterResponse.fromMap),
      ),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
    );
  }
}

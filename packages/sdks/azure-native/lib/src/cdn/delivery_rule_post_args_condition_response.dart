// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'post_args_match_condition_parameters_response.dart';

/// Defines the PostArgs condition for the delivery rule.
class const DeliveryRulePostArgsConditionResponse({
  /// Request variable to compare with.
  /// Expected value is 'PostArgs'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the condition.
  required final pulumi.Input<PostArgsMatchConditionParametersResponse>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            PostArgsMatchConditionParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        PostArgsMatchConditionParametersResponse.fromMap,
      ),
    );
  }
}

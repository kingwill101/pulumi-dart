// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'url_file_extension_match_condition_parameters_response.dart';

/// Defines the UrlFileExtension condition for the delivery rule.
class const DeliveryRuleUrlFileExtensionConditionResponse({
  /// Request variable to compare with.
  /// Expected value is 'UrlFileExtension'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the condition.
  required final pulumi.Input<UrlFileExtensionMatchConditionParametersResponse>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            UrlFileExtensionMatchConditionParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        UrlFileExtensionMatchConditionParametersResponse.fromMap,
      ),
    );
  }
}

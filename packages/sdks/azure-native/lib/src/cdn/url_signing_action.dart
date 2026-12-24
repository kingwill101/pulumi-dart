// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'url_signing_action_parameters.dart';

/// Defines the url signing action for the delivery rule.
class const UrlSigningAction({
  /// The name of the action for the delivery rule.
  /// Expected value is 'UrlSigning'.
  required final pulumi.Input<String> name,

  /// Defines the parameters for the action.
  required final pulumi.Input<UrlSigningActionParameters> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            UrlSigningActionParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        UrlSigningActionParameters.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_properties_response.dart';

/// Properties of a HorizonDB parameter group.
class const HorizonDbParameterGroupPropertiesResponse({
  /// Indicates whether the parameters should be applied immediately.
  final pulumi.Input<bool?>? applyImmediately,

  /// Description of the parameter group.
  final pulumi.Input<String?>? description,

  /// Parameters in the parameter group.
  final pulumi.Input<List<ParameterPropertiesResponse>?>? parameters,

  /// PostgreSQL version for the parameter group.
  final pulumi.Input<int?>? pgVersion,

  /// The provisioning state of the parameter group.
  required final pulumi.Input<String> provisioningState,

  /// Current version of the parameter group.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyImmediately': ?applyImmediately,
      'description': ?description,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParameterPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pgVersion': ?pgVersion,
      'provisioningState': provisioningState,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, ParameterPropertiesResponse.fromMap),
      ),
      pgVersion: pulumi.decodeOptionalInput(map['pgVersion'], pulumi.decodeInt),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}

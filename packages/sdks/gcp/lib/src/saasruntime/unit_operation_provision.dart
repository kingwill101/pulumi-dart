// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unit_operation_provision_input_variable.dart';

class const UnitOperationProvision({
  /// Set of input variables. Maximum 100. (optional)
  /// Structure is documented below.
  final pulumi.Input<List<UnitOperationProvisionInputVariable>?>?
  inputVariables,

  /// Reference to the Release object to use for the Unit. (optional).
  final pulumi.Input<String?>? release,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<UnitOperationProvisionInputVariable>,
            List<Map<String, dynamic>>
          >(
            inputVariables,
            (value) =>
                pulumi.Input.encodeList<
                  UnitOperationProvisionInputVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'release': ?release,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputVariables: pulumi.decodeOptionalInput(
        map['inputVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          UnitOperationProvisionInputVariable.fromMap,
        ),
      ),
      release: pulumi.decodeOptionalInput(map['release'], pulumi.decodeString),
    );
  }
}

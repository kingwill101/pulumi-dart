// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'framework_control_input_parameter.dart';
import 'framework_control_scope.dart';

class const FrameworkControl({
  /// One or more input parameter blocks. An example of a control with two parameters is: "backup plan frequency is at least daily and the retention period is at least 1 year". The first parameter is daily. The second parameter is 1 year. Detailed below.
  final pulumi.Input<List<FrameworkControlInputParameter>?>? inputParameters,

  /// Name of a control. This name is between 1 and 256 characters.
  required final pulumi.Input<String> name,

  /// Scope of a control. The control scope defines what the control will evaluate. Three examples of control scopes are: a specific backup plan, all backup plans with a specific tag, or all backup plans. Detailed below.
  final pulumi.Input<FrameworkControlScope?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrameworkControlInputParameter>,
            List<Map<String, dynamic>>
          >(
            inputParameters,
            (value) =>
                pulumi.Input.encodeList<
                  FrameworkControlInputParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            FrameworkControlScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputParameters: pulumi.decodeOptionalInput(
        map['inputParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          FrameworkControlInputParameter.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        FrameworkControlScope.fromMap,
      ),
    );
  }
}

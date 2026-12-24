// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_framework_control_input_parameter.dart';
import 'get_framework_control_scope.dart';

class const GetFrameworkControl({
  /// One or more input parameter blocks. An example of a control with two parameters is: "backup plan frequency is at least daily and the retention period is at least 1 year". The first parameter is daily. The second parameter is 1 year. Detailed below.
  required final pulumi.Input<List<GetFrameworkControlInputParameter>>
  inputParameters,

  /// Backup framework name.
  required final pulumi.Input<String> name,

  /// Scope of a control. The control scope defines what the control will evaluate. Three examples of control scopes are: a specific backup plan, all backup plans with a specific tag, or all backup plans. Detailed below.
  required final pulumi.Input<List<GetFrameworkControlScope>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputParameters':
          pulumi.Input.mapInputValue<
            List<GetFrameworkControlInputParameter>,
            List<Map<String, dynamic>>
          >(
            inputParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrameworkControlInputParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'scopes':
          pulumi.Input.mapInputValue<
            List<GetFrameworkControlScope>,
            List<Map<String, dynamic>>
          >(
            scopes,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrameworkControlScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputParameters: pulumi.decodeInput(
        map['inputParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrameworkControlInputParameter.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) =>
            pulumi.decodeObjectList(value, GetFrameworkControlScope.fromMap),
      ),
    );
  }
}

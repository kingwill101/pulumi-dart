// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geneva_action_parameter.dart';

/// Configuration for a Geneva action
class const GenevaActionConfig({
  /// Name of the Geneva action
  final pulumi.Input<String?>? actionName,

  /// Parameters for the Geneva action
  final pulumi.Input<List<GenevaActionParameter>?>? actionParameters,

  /// Indicates whether approval is required for this action
  final pulumi.Input<bool?>? approvalRequired,

  /// Extension associated with the action
  final pulumi.Input<String?>? extension,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionName': ?actionName,
      'actionParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GenevaActionParameter>,
            List<Map<String, dynamic>>
          >(
            actionParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GenevaActionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approvalRequired': ?approvalRequired,
      'extension': ?extension,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeOptionalInput(
        map['actionName'],
        pulumi.decodeString,
      ),
      actionParameters: pulumi.decodeOptionalInput(
        map['actionParameters'],
        (value) =>
            pulumi.decodeObjectList(value, GenevaActionParameter.fromMap),
      ),
      approvalRequired: pulumi.decodeOptionalInput(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      extension: pulumi.decodeOptionalInput(
        map['extension'],
        pulumi.decodeString,
      ),
    );
  }
}

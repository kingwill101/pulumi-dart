// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geneva_action_parameter_response.dart';

/// Configuration for a Geneva action
class const GenevaActionConfigResponse({
  /// Name of the Geneva action
  final pulumi.Input<String?>? actionName,

  /// Parameters for the Geneva action
  final pulumi.Input<List<GenevaActionParameterResponse>?>? actionParameters,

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
            List<GenevaActionParameterResponse>,
            List<Map<String, dynamic>>
          >(
            actionParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GenevaActionParameterResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          GenevaActionParameterResponse.fromMap,
        ),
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

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elastic_get_open_aistatus_args_doc}
/// Arguments for getOpenAIStatus.
/// {@endtemplate}
/// {@macro pulumi_elastic_get_open_aistatus_args_doc}
class const GetOpenAIStatusArgs({
  /// OpenAI Integration name
  required final pulumi.Input<String> integrationName,

  /// Monitor resource name
  required final pulumi.Input<String> monitorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationName': integrationName,
      'monitorName': monitorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationName: pulumi.decodeInput(
        map['integrationName'],
        pulumi.decodeString,
      ),
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

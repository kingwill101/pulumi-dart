// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resources created in Azure DevOps repository.
class const AzureDevOpsResourceInfoResponse({
  /// Id of the pipeline created for the source-control.
  final pulumi.Input<String?>? pipelineId,

  /// Id of the service-connection created for the source-control.
  final pulumi.Input<String?>? serviceConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineId': ?pipelineId,
      'serviceConnectionId': ?serviceConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineId: pulumi.decodeOptionalInput(
        map['pipelineId'],
        pulumi.decodeString,
      ),
      serviceConnectionId: pulumi.decodeOptionalInput(
        map['serviceConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}

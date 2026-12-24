// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_mesh_analysis_message_base_response.dart';

/// AnalysisMessage is a single message produced by an analyzer, and it used to communicate to the end user about the state of their Service Mesh configuration.
class const ServiceMeshAnalysisMessageResponse({
  /// A UI can combine these args with a template (based on message_base.type) to produce an internationalized message.
  required final pulumi.Input<Map<String, String>> args,

  /// A human readable description of what the error means. It is suitable for non-internationalize display purposes.
  required final pulumi.Input<String> description,

  /// Details common to all types of Istio and ServiceMesh analysis messages.
  required final pulumi.Input<ServiceMeshAnalysisMessageBaseResponse>
  messageBase,

  /// A list of strings specifying the resource identifiers that were the cause of message generation. A "path" here may be: * MEMBERSHIP_ID if the cause is a specific member cluster * MEMBERSHIP_ID/(NAMESPACE\/)?RESOURCETYPE/NAME if the cause is a resource in a cluster
  required final pulumi.Input<List<String>> resourcePaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'description': description,
      'messageBase':
          pulumi.Input.mapInputValue<
            ServiceMeshAnalysisMessageBaseResponse,
            Map<String, dynamic>
          >(messageBase, (value) => value.toMap()),
      'resourcePaths': resourcePaths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      messageBase: pulumi.decodeObjectInput(
        map['messageBase'],
        ServiceMeshAnalysisMessageBaseResponse.fromMap,
      ),
      resourcePaths: pulumi.decodeInput(
        map['resourcePaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

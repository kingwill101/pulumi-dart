// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_workflow_details_on_partial_upload.dart';
import 'server_workflow_details_on_upload.dart';

class const ServerWorkflowDetails({
  /// Trigger that starts a workflow if a file is only partially uploaded. See `onPartialUpload` Block below for details.
  final pulumi.Input<ServerWorkflowDetailsOnPartialUpload?>? onPartialUpload,

  /// Trigger that starts a workflow: the workflow begins to execute after a file is uploaded. See `onUpload` Block below for details.
  final pulumi.Input<ServerWorkflowDetailsOnUpload?>? onUpload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onPartialUpload':
          ?pulumi.Input.mapOptionalInputValue<
            ServerWorkflowDetailsOnPartialUpload,
            Map<String, dynamic>
          >(onPartialUpload, (value) => value.toMap()),
      'onUpload':
          ?pulumi.Input.mapOptionalInputValue<
            ServerWorkflowDetailsOnUpload,
            Map<String, dynamic>
          >(onUpload, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onPartialUpload: pulumi.decodeOptionalObjectInput(
        map['onPartialUpload'],
        ServerWorkflowDetailsOnPartialUpload.fromMap,
      ),
      onUpload: pulumi.decodeOptionalObjectInput(
        map['onUpload'],
        ServerWorkflowDetailsOnUpload.fromMap,
      ),
    );
  }
}

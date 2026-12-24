// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_image_version_response.dart';

/// The node image upgrade specs for the update run.
class const NodeImageSelectionStatusResponse({
  /// The image versions to upgrade the nodes to.
  required final pulumi.Input<List<NodeImageVersionResponse>>
  selectedNodeImageVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'selectedNodeImageVersions':
          pulumi.Input.mapInputValue<
            List<NodeImageVersionResponse>,
            List<Map<String, dynamic>>
          >(
            selectedNodeImageVersions,
            (value) =>
                pulumi.Input.encodeList<
                  NodeImageVersionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      selectedNodeImageVersions: pulumi.decodeInput(
        map['selectedNodeImageVersions'],
        (value) =>
            pulumi.decodeObjectList(value, NodeImageVersionResponse.fromMap),
      ),
    );
  }
}

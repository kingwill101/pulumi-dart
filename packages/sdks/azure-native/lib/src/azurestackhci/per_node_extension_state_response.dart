// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_instance_view_response.dart';

/// Status of Arc Extension for a particular node in HCI Cluster.
class const PerNodeExtensionStateResponse({
  /// Fully qualified resource ID for the particular Arc Extension on this node.
  required final pulumi.Input<String> extension,

  /// The extension instance view.
  required final pulumi.Input<ExtensionInstanceViewResponse> instanceView,

  /// Name of the node in HCI Cluster.
  required final pulumi.Input<String> name,

  /// State of Arc Extension in this node.
  required final pulumi.Input<String> state,

  /// Specifies the version of the script handler.
  required final pulumi.Input<String> typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extension': extension,
      'instanceView':
          pulumi.Input.mapInputValue<
            ExtensionInstanceViewResponse,
            Map<String, dynamic>
          >(instanceView, (value) => value.toMap()),
      'name': name,
      'state': state,
      'typeHandlerVersion': typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extension: pulumi.decodeInput(map['extension'], pulumi.decodeString),
      instanceView: pulumi.decodeObjectInput(
        map['instanceView'],
        ExtensionInstanceViewResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}

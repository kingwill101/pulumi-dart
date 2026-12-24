// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Remote Support Node Settings of the cluster.
class const RemoteSupportNodeSettingsResponse({
  /// Arc ResourceId of the Node
  required final pulumi.Input<String> arcResourceId,

  /// Remote Support Access Connection Error Message on the Node
  required final pulumi.Input<String> connectionErrorMessage,

  /// Remote Support Access Connection Status on the Node
  required final pulumi.Input<String> connectionStatus,

  /// Remote Support Enablement Request Created TimeStamp on the Node
  required final pulumi.Input<String> createdAt,

  /// Remote Support Access Connection State on the Node
  required final pulumi.Input<String> state,

  /// Remote Support Transcript location on the node
  required final pulumi.Input<String> transcriptLocation,

  /// Remote Support Enablement Request Updated TimeStamp on the Node
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcResourceId': arcResourceId,
      'connectionErrorMessage': connectionErrorMessage,
      'connectionStatus': connectionStatus,
      'createdAt': createdAt,
      'state': state,
      'transcriptLocation': transcriptLocation,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcResourceId: pulumi.decodeInput(
        map['arcResourceId'],
        pulumi.decodeString,
      ),
      connectionErrorMessage: pulumi.decodeInput(
        map['connectionErrorMessage'],
        pulumi.decodeString,
      ),
      connectionStatus: pulumi.decodeInput(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      transcriptLocation: pulumi.decodeInput(
        map['transcriptLocation'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}

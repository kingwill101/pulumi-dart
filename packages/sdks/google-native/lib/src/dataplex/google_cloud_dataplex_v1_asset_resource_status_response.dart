// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the resource referenced by an asset.
class const GoogleCloudDataplexV1AssetResourceStatusResponse({
  /// Service account associated with the BigQuery Connection.
  required final pulumi.Input<String> managedAccessIdentity,

  /// Additional information about the current state.
  required final pulumi.Input<String> message,

  /// The current state of the managed resource.
  required final pulumi.Input<String> state,

  /// Last update time of the status.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedAccessIdentity': managedAccessIdentity,
      'message': message,
      'state': state,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedAccessIdentity: pulumi.decodeInput(
        map['managedAccessIdentity'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}

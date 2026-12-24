// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents state information for a MetadataStore.
class const GoogleCloudAiplatformV1beta1MetadataStoreMetadataStoreStateResponse({
  /// The disk utilization of the MetadataStore in bytes.
  required final pulumi.Input<String> diskUtilizationBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskUtilizationBytes': diskUtilizationBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskUtilizationBytes: pulumi.decodeInput(
        map['diskUtilizationBytes'],
        pulumi.decodeString,
      ),
    );
  }
}

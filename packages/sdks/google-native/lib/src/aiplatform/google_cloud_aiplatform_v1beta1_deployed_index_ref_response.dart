// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Points to a DeployedIndex.
class const GoogleCloudAiplatformV1beta1DeployedIndexRefResponse({
  /// Immutable. The ID of the DeployedIndex in the above IndexEndpoint.
  required final pulumi.Input<String> deployedIndexId,

  /// Immutable. A resource name of the IndexEndpoint.
  required final pulumi.Input<String> indexEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployedIndexId': deployedIndexId,
      'indexEndpoint': indexEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployedIndexId: pulumi.decodeInput(
        map['deployedIndexId'],
        pulumi.decodeString,
      ),
      indexEndpoint: pulumi.decodeInput(
        map['indexEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}

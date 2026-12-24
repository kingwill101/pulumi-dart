// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiIndexDeployedIndex({
  /// (Output)
  /// The ID of the DeployedIndex in the above IndexEndpoint.
  final pulumi.Input<String?>? deployedIndexId,

  /// (Output)
  /// A resource name of the IndexEndpoint.
  final pulumi.Input<String?>? indexEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployedIndexId': ?deployedIndexId,
      'indexEndpoint': ?indexEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployedIndexId: pulumi.decodeOptionalInput(
        map['deployedIndexId'],
        pulumi.decodeString,
      ),
      indexEndpoint: pulumi.decodeOptionalInput(
        map['indexEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}

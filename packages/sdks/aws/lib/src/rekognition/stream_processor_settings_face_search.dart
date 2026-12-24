// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamProcessorSettingsFaceSearch({
  /// ID of a collection that contains faces that you want to search for.
  required final pulumi.Input<String> collectionId,

  /// Minimum face match confidence score that must be met to return a result for a recognized face.
  final pulumi.Input<double?>? faceMatchThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'faceMatchThreshold': ?faceMatchThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      faceMatchThreshold: pulumi.decodeOptionalInput(
        map['faceMatchThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}

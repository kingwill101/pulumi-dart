// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobDebugHookConfigCollectionConfiguration({
  /// Name of the tensor collection.
  final pulumi.Input<String?>? collectionName,

  /// Map of parameters for the tensor collection.
  final pulumi.Input<Map<String, String>?>? collectionParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionName': ?collectionName,
      'collectionParameters': ?collectionParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionName: pulumi.decodeOptionalInput(
        map['collectionName'],
        pulumi.decodeString,
      ),
      collectionParameters: pulumi.decodeOptionalInput(
        map['collectionParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firestore_v1beta2_get_index_firestore_v1beta2_args_doc}
/// Arguments for getIndex.
/// {@endtemplate}
/// {@macro pulumi_firestore_v1beta2_get_index_firestore_v1beta2_args_doc}
class const GetIndexFirestoreV1beta2Args({
  required final pulumi.Input<String> collectionGroupId,
  required final pulumi.Input<String> databaseId,
  required final pulumi.Input<String> indexId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionGroupId': collectionGroupId,
      'databaseId': databaseId,
      'indexId': indexId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionGroupId: pulumi.decodeInput(
        map['collectionGroupId'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      indexId: pulumi.decodeInput(map['indexId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

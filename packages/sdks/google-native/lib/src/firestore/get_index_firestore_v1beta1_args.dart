// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firestore_v1beta1_get_index_firestore_v1beta1_args_doc}
/// Arguments for getIndex.
/// {@endtemplate}
/// {@macro pulumi_firestore_v1beta1_get_index_firestore_v1beta1_args_doc}
class const GetIndexFirestoreV1beta1Args({
  required final pulumi.Input<String> databaseId,
  required final pulumi.Input<String> indexId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'indexId': indexId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      indexId: pulumi.decodeInput(map['indexId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

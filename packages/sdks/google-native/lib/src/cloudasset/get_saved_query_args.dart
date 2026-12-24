// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudasset_v1_get_saved_query_args_doc}
/// Arguments for getSavedQuery.
/// {@endtemplate}
/// {@macro pulumi_cloudasset_v1_get_saved_query_args_doc}
class const GetSavedQueryArgs({
  required final pulumi.Input<String> savedQueryId,
  required final pulumi.Input<String> v1Id,
  required final pulumi.Input<String> v1Id1,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'savedQueryId': savedQueryId,
      'v1Id': v1Id,
      'v1Id1': v1Id1,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      savedQueryId: pulumi.decodeInput(
        map['savedQueryId'],
        pulumi.decodeString,
      ),
      v1Id: pulumi.decodeInput(map['v1Id'], pulumi.decodeString),
      v1Id1: pulumi.decodeInput(map['v1Id1'], pulumi.decodeString),
    );
  }
}

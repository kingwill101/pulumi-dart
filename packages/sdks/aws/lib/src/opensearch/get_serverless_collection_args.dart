// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_opensearch_get_serverless_collection_get_serverless_collection_args_doc}
/// Arguments for getServerlessCollection.
/// {@endtemplate}
/// {@macro pulumi_opensearch_get_serverless_collection_get_serverless_collection_args_doc}
class const GetServerlessCollectionArgs({
  /// ID of the collection.
  final pulumi.Input<String?>? id,

  /// Name of the collection.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; Exactly one of `id` or `name` is required.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

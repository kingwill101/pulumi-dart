import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_mongo_specifications_get_mongo_specifications_args_doc}
/// Arguments for getMongoSpecifications.
/// {@endtemplate}
/// {@macro pulumi_index_get_mongo_specifications_get_mongo_specifications_args_doc}
class const GetMongoSpecificationsArgs({
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}

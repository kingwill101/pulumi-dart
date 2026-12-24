// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformKnowledgeBaseDataSourcesDatasourceSpacesDataSource({
  /// The name of the Spaces bucket
  final pulumi.Input<String?>? bucketName,

  /// The path to the item in the bucket
  final pulumi.Input<String?>? itemPath,

  /// The region of the Spaces bucket
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'itemPath': ?itemPath,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      itemPath: pulumi.decodeOptionalInput(
        map['itemPath'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

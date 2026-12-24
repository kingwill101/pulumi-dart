// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformKnowledgeBaseDataSourcesDatasourceFileUploadDataSource({
  /// The original name of the uploaded file
  final pulumi.Input<String?>? originalFileName,

  /// The size of the file in bytes
  final pulumi.Input<String?>? sizeInBytes,

  /// The stored object key for the file
  final pulumi.Input<String?>? storedObjectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'originalFileName': ?originalFileName,
      'sizeInBytes': ?sizeInBytes,
      'storedObjectKey': ?storedObjectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originalFileName: pulumi.decodeOptionalInput(
        map['originalFileName'],
        pulumi.decodeString,
      ),
      sizeInBytes: pulumi.decodeOptionalInput(
        map['sizeInBytes'],
        pulumi.decodeString,
      ),
      storedObjectKey: pulumi.decodeOptionalInput(
        map['storedObjectKey'],
        pulumi.decodeString,
      ),
    );
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStorageBucket.
class const GetStorageBucketResult({
  final List<String>? allowedFileExtensions,
  final bool? antivirus,
  final String? compression,
  final String? createdAt,
  final bool? enabled,
  final bool? encryption,
  final bool? fileSecurity,
  final String? id,
  final int? maximumFileSize,
  final String? name,
  final String? projectId,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFileExtensions': ?allowedFileExtensions,
      'antivirus': ?antivirus,
      'compression': ?compression,
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'encryption': ?encryption,
      'fileSecurity': ?fileSecurity,
      'id': ?id,
      'maximumFileSize': ?maximumFileSize,
      'name': ?name,
      'projectId': ?projectId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFileExtensions: pulumi.decodeOptional(
        map['allowedFileExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      antivirus: pulumi.decodeOptional(map['antivirus'], pulumi.decodeBool),
      compression: pulumi.decodeOptional(
        map['compression'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      encryption: pulumi.decodeOptional(map['encryption'], pulumi.decodeBool),
      fileSecurity: pulumi.decodeOptional(
        map['fileSecurity'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maximumFileSize: pulumi.decodeOptional(
        map['maximumFileSize'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}

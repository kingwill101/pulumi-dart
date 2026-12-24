// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiHubInstanceConfig({
  /// Optional. The Customer Managed Encryption Key (CMEK) used for data encryption.
  /// The CMEK name should follow the format of
  /// `projects/([^/]+)/locations/([^/]+)/keyRings/([^/]+)/cryptoKeys/([^/]+)`,
  /// where the location must match the instance location.
  /// If the CMEK is not provided, a GMEK will be created for the instance.
  final pulumi.Input<String?>? cmekKeyName,

  /// Optional. If true, the search will be disabled for the instance. The default value
  /// is false.
  final pulumi.Input<bool?>? disableSearch,

  /// Optional. Encryption type for the region. If the encryption type is CMEK, the
  /// cmekKeyName must be provided. If no encryption type is provided,
  /// GMEK will be used.
  /// Possible values:
  /// ENCRYPTION_TYPE_UNSPECIFIED
  /// GMEK
  /// CMEK
  final pulumi.Input<String?>? encryptionType,

  /// Optional. The name of the Vertex AI location where the data store is stored.
  final pulumi.Input<String?>? vertexLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cmekKeyName': ?cmekKeyName,
      'disableSearch': ?disableSearch,
      'encryptionType': ?encryptionType,
      'vertexLocation': ?vertexLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cmekKeyName: pulumi.decodeOptionalInput(
        map['cmekKeyName'],
        pulumi.decodeString,
      ),
      disableSearch: pulumi.decodeOptionalInput(
        map['disableSearch'],
        pulumi.decodeBool,
      ),
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      vertexLocation: pulumi.decodeOptionalInput(
        map['vertexLocation'],
        pulumi.decodeString,
      ),
    );
  }
}

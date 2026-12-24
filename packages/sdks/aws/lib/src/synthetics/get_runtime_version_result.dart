// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRuntimeVersion.
class const GetRuntimeVersionResult({
  /// Date of deprecation if the runtme version is deprecated.
  final String? deprecationDate,

  /// Description of the runtime version, created by Amazon.
  final String? description,

  /// Name of the runtime version. For a list of valid runtime versions, see [Canary Runtime Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
  final String? id,
  final bool? latest,
  final String? prefix,
  final String? region,

  /// Date that the runtime version was released.
  final String? releaseDate,
  final String? version,

  /// Name of the runtime version. For a list of valid runtime versions, see [Canary Runtime Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
  final String? versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deprecationDate': ?deprecationDate,
      'description': ?description,
      'id': ?id,
      'latest': ?latest,
      'prefix': ?prefix,
      'region': ?region,
      'releaseDate': ?releaseDate,
      'version': ?version,
      'versionName': ?versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deprecationDate: pulumi.decodeOptional(
        map['deprecationDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latest: pulumi.decodeOptional(map['latest'], pulumi.decodeBool),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      releaseDate: pulumi.decodeOptional(
        map['releaseDate'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      versionName: pulumi.decodeOptional(
        map['versionName'],
        pulumi.decodeString,
      ),
    );
  }
}

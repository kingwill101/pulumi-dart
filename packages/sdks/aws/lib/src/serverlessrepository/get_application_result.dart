// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApplication.
class const GetApplicationResult({
  /// ARN of the application.
  final String? applicationId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the application.
  final String? name,
  final String? region,

  /// A list of capabilities describing the permissions needed to deploy the application.
  final List<String>? requiredCapabilities,
  final String? semanticVersion,

  /// URL pointing to the source code of the application version.
  final String? sourceCodeUrl,

  /// URL pointing to the Cloud Formation template for the application version.
  final String? templateUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'requiredCapabilities': ?requiredCapabilities,
      'semanticVersion': ?semanticVersion,
      'sourceCodeUrl': ?sourceCodeUrl,
      'templateUrl': ?templateUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptional(
        map['applicationId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requiredCapabilities: pulumi.decodeOptional(
        map['requiredCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      semanticVersion: pulumi.decodeOptional(
        map['semanticVersion'],
        pulumi.decodeString,
      ),
      sourceCodeUrl: pulumi.decodeOptional(
        map['sourceCodeUrl'],
        pulumi.decodeString,
      ),
      templateUrl: pulumi.decodeOptional(
        map['templateUrl'],
        pulumi.decodeString,
      ),
    );
  }
}

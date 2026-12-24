// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_code_signing_config_allowed_publisher.dart';
import 'get_code_signing_config_policy.dart';

/// Result data returned by getCodeSigningConfig.
class const GetCodeSigningConfigResult({
  /// List of allowed publishers as signing profiles for this code signing configuration. See below.
  final List<GetCodeSigningConfigAllowedPublisher>? allowedPublishers,
  final String? arn,

  /// Unique identifier for the code signing configuration.
  final String? configId,

  /// Code signing configuration description.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Date and time that the code signing configuration was last modified.
  final String? lastModified,

  /// List of code signing policies that control the validation failure action for signature mismatch or expiry. See below.
  final List<GetCodeSigningConfigPolicy>? policies,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedPublishers': ?switch (allowedPublishers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCodeSigningConfigAllowedPublisher,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'arn': ?arn,
      'configId': ?configId,
      'description': ?description,
      'id': ?id,
      'lastModified': ?lastModified,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCodeSigningConfigPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedPublishers: pulumi.decodeOptional(
        map['allowedPublishers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCodeSigningConfigAllowedPublisher.fromMap,
        ),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      configId: pulumi.decodeOptional(map['configId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) =>
            pulumi.decodeObjectList(value, GetCodeSigningConfigPolicy.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}

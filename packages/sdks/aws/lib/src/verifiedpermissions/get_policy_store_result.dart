// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_store_validation_setting.dart';

/// Result data returned by getPolicyStore.
class const GetPolicyStoreResult({
  /// ARN of the Policy Store.
  final String? arn,

  /// Date the Policy Store was created.
  final String? createdDate,

  /// Whether the policy store can be deleted.
  final String? deletionProtection,

  /// Description of the Policy Store.
  final String? description,
  final String? id,

  /// Date the Policy Store was last updated.
  final String? lastUpdatedDate,
  final String? region,

  /// Map of key-value pairs associated with the policy store.
  final Map<String, String>? tags,

  /// Validation settings for the policy store. See Validation Settings below.
  final List<GetPolicyStoreValidationSetting>? validationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdDate': ?createdDate,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'id': ?id,
      'lastUpdatedDate': ?lastUpdatedDate,
      'region': ?region,
      'tags': ?tags,
      'validationSettings': ?switch (validationSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPolicyStoreValidationSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedDate: pulumi.decodeOptional(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validationSettings: pulumi.decodeOptional(
        map['validationSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPolicyStoreValidationSetting.fromMap,
        ),
      ),
    );
  }
}

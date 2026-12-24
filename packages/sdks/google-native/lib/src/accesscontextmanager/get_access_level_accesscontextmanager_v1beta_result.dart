// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_level_response_accesscontextmanager_v1beta.dart';
import 'custom_level_response_accesscontextmanager_v1beta.dart';

/// Result data returned by getAccessLevel.
class const GetAccessLevelAccesscontextmanagerV1betaResult({
  /// A `BasicLevel` composed of `Conditions`.
  final BasicLevelResponseAccesscontextmanagerV1beta? basic,

  /// A `CustomLevel` written in the Common Expression Language.
  final CustomLevelResponseAccesscontextmanagerV1beta? custom,

  /// Description of the `AccessLevel` and its use. Does not affect behavior.
  final String? description,

  /// Resource name for the `AccessLevel`. Format: `accessPolicies/{access_policy}/accessLevels/{access_level}`. The `access_level` component must begin with a letter, followed by alphanumeric characters or `_`. Its maximum length is 50 characters. After you create an `AccessLevel`, you cannot change its `name`.
  final String? name,

  /// Human readable title. Must be unique within the Policy.
  final String? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basic': ?basic?.toMap(),
      'custom': ?custom?.toMap(),
      'description': ?description,
      'name': ?name,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basic: pulumi.decodeNullableObject(
        map['basic'],
        BasicLevelResponseAccesscontextmanagerV1beta.fromMap,
      ),
      custom: pulumi.decodeNullableObject(
        map['custom'],
        CustomLevelResponseAccesscontextmanagerV1beta.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
    );
  }
}

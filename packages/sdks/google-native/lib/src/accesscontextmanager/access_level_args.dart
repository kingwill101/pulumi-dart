// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_level.dart';
import 'custom_level.dart';

/// {@template pulumi_accesscontextmanager_v1_access_level_args_doc}
/// The set of arguments for AccessLevel.
/// {@endtemplate}
/// {@macro pulumi_accesscontextmanager_v1_access_level_args_doc}
class const AccessLevelArgs({
  required final pulumi.Input<String> accessPolicyId,

  /// A `BasicLevel` composed of `Conditions`.
  final pulumi.Input<BasicLevel?>? basic,

  /// A `CustomLevel` written in the Common Expression Language.
  final pulumi.Input<CustomLevel?>? custom,

  /// Description of the `AccessLevel` and its use. Does not affect behavior.
  final pulumi.Input<String?>? description,

  /// Resource name for the `AccessLevel`. Format: `accessPolicies/{access_policy}/accessLevels/{access_level}`. The `access_level` component must begin with a letter, followed by alphanumeric characters or `_`. Its maximum length is 50 characters. After you create an `AccessLevel`, you cannot change its `name`.
  final pulumi.Input<String?>? name,

  /// Human readable title. Must be unique within the Policy.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyId': accessPolicyId,
      'basic':
          ?pulumi.Input.mapOptionalInputValue<BasicLevel, Map<String, dynamic>>(
            basic,
            (value) => value.toMap(),
          ),
      'custom':
          ?pulumi.Input.mapOptionalInputValue<
            CustomLevel,
            Map<String, dynamic>
          >(custom, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyId: pulumi.decodeInput(
        map['accessPolicyId'],
        pulumi.decodeString,
      ),
      basic: pulumi.decodeOptionalObjectInput(map['basic'], BasicLevel.fromMap),
      custom: pulumi.decodeOptionalObjectInput(
        map['custom'],
        CustomLevel.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}

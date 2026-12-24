// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRandomPassword.
class const GetRandomPasswordResult({
  final String? excludeCharacters,
  final bool? excludeLowercase,
  final bool? excludeNumbers,
  final bool? excludePunctuation,
  final bool? excludeUppercase,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includeSpace,
  final int? passwordLength,

  /// Random password.
  final String? randomPassword,
  final String? region,
  final bool? requireEachIncludedType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeCharacters': ?excludeCharacters,
      'excludeLowercase': ?excludeLowercase,
      'excludeNumbers': ?excludeNumbers,
      'excludePunctuation': ?excludePunctuation,
      'excludeUppercase': ?excludeUppercase,
      'id': ?id,
      'includeSpace': ?includeSpace,
      'passwordLength': ?passwordLength,
      'randomPassword': ?randomPassword,
      'region': ?region,
      'requireEachIncludedType': ?requireEachIncludedType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeCharacters: pulumi.decodeOptional(
        map['excludeCharacters'],
        pulumi.decodeString,
      ),
      excludeLowercase: pulumi.decodeOptional(
        map['excludeLowercase'],
        pulumi.decodeBool,
      ),
      excludeNumbers: pulumi.decodeOptional(
        map['excludeNumbers'],
        pulumi.decodeBool,
      ),
      excludePunctuation: pulumi.decodeOptional(
        map['excludePunctuation'],
        pulumi.decodeBool,
      ),
      excludeUppercase: pulumi.decodeOptional(
        map['excludeUppercase'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeSpace: pulumi.decodeOptional(
        map['includeSpace'],
        pulumi.decodeBool,
      ),
      passwordLength: pulumi.decodeOptional(
        map['passwordLength'],
        pulumi.decodeInt,
      ),
      randomPassword: pulumi.decodeOptional(
        map['randomPassword'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requireEachIncludedType: pulumi.decodeOptional(
        map['requireEachIncludedType'],
        pulumi.decodeBool,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_secretsmanager_get_random_password_get_random_password_args_doc}
/// Arguments for getRandomPassword.
/// {@endtemplate}
/// {@macro pulumi_secretsmanager_get_random_password_get_random_password_args_doc}
class const GetRandomPasswordArgs({
  /// String of the characters that you don't want in the password.
  final pulumi.Input<String?>? excludeCharacters,

  /// Whether to exclude lowercase letters from the password.
  final pulumi.Input<bool?>? excludeLowercase,

  /// Whether to exclude numbers from the password.
  final pulumi.Input<bool?>? excludeNumbers,

  /// Whether to exclude the following punctuation characters from the password: ``! " # $ % & ' ( ) * + , - . / : ; &lt; = &gt; ? @ [ \ ] ^ _ ` { | } ~ .``
  final pulumi.Input<bool?>? excludePunctuation,

  /// Whether to exclude uppercase letters from the password.
  final pulumi.Input<bool?>? excludeUppercase,

  /// Whether to include the space character.
  final pulumi.Input<bool?>? includeSpace,

  /// Length of the password.
  final pulumi.Input<int?>? passwordLength,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to include at least one upper and lowercase letter, one number, and one punctuation.
  final pulumi.Input<bool?>? requireEachIncludedType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeCharacters': ?excludeCharacters,
      'excludeLowercase': ?excludeLowercase,
      'excludeNumbers': ?excludeNumbers,
      'excludePunctuation': ?excludePunctuation,
      'excludeUppercase': ?excludeUppercase,
      'includeSpace': ?includeSpace,
      'passwordLength': ?passwordLength,
      'region': ?region,
      'requireEachIncludedType': ?requireEachIncludedType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeCharacters: pulumi.decodeOptionalInput(
        map['excludeCharacters'],
        pulumi.decodeString,
      ),
      excludeLowercase: pulumi.decodeOptionalInput(
        map['excludeLowercase'],
        pulumi.decodeBool,
      ),
      excludeNumbers: pulumi.decodeOptionalInput(
        map['excludeNumbers'],
        pulumi.decodeBool,
      ),
      excludePunctuation: pulumi.decodeOptionalInput(
        map['excludePunctuation'],
        pulumi.decodeBool,
      ),
      excludeUppercase: pulumi.decodeOptionalInput(
        map['excludeUppercase'],
        pulumi.decodeBool,
      ),
      includeSpace: pulumi.decodeOptionalInput(
        map['includeSpace'],
        pulumi.decodeBool,
      ),
      passwordLength: pulumi.decodeOptionalInput(
        map['passwordLength'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requireEachIncludedType: pulumi.decodeOptionalInput(
        map['requireEachIncludedType'],
        pulumi.decodeBool,
      ),
    );
  }
}

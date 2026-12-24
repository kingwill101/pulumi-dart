// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of GenerateSecretString
class const GenerateSecretStringResponse({
  /// A string of the characters that you don't want in the password.
  final pulumi.Input<String?>? excludeCharacters,

  /// Specifies whether to exclude lowercase letters from the password. If you don't include this switch, the password can contain lowercase letters.
  final pulumi.Input<bool?>? excludeLowercase,

  /// Specifies whether to exclude numbers from the password. If you don't include this switch, the password can contain numbers.
  final pulumi.Input<bool?>? excludeNumbers,

  /// Specifies whether to exclude the following punctuation characters from the password: ``! ' # $ % & ' ( ) * + , - . / : ; &lt; = &gt; ? @ [ \ ] ^ _ ` { | } ~``. If you don't include this switch, the password can contain punctuation.
  final pulumi.Input<bool?>? excludePunctuation,

  /// Specifies whether to exclude uppercase letters from the password. If you don't include this switch, the password can contain uppercase letters.
  final pulumi.Input<bool?>? excludeUppercase,

  /// The JSON key name for the key/value pair, where the value is the generated password. This pair is added to the JSON structure specified by the ``SecretStringTemplate`` parameter. If you specify this parameter, then you must also specify ``SecretStringTemplate``.
  final pulumi.Input<String?>? generateStringKey,

  /// Specifies whether to include the space character. If you include this switch, the password can contain space characters.
  final pulumi.Input<bool?>? includeSpace,

  /// The length of the password. If you don't include this parameter, the default length is 32 characters.
  final pulumi.Input<int?>? passwordLength,

  /// Specifies whether to include at least one upper and lowercase letter, one number, and one punctuation. If you don't include this switch, the password contains at least one of every character type.
  final pulumi.Input<bool?>? requireEachIncludedType,

  /// A template that the generated string must match. When you make a change to this property, a new secret version is created.
  final pulumi.Input<String?>? secretStringTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeCharacters': ?excludeCharacters,
      'excludeLowercase': ?excludeLowercase,
      'excludeNumbers': ?excludeNumbers,
      'excludePunctuation': ?excludePunctuation,
      'excludeUppercase': ?excludeUppercase,
      'generateStringKey': ?generateStringKey,
      'includeSpace': ?includeSpace,
      'passwordLength': ?passwordLength,
      'requireEachIncludedType': ?requireEachIncludedType,
      'secretStringTemplate': ?secretStringTemplate,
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
      generateStringKey: pulumi.decodeOptionalInput(
        map['generateStringKey'],
        pulumi.decodeString,
      ),
      includeSpace: pulumi.decodeOptionalInput(
        map['includeSpace'],
        pulumi.decodeBool,
      ),
      passwordLength: pulumi.decodeOptionalInput(
        map['passwordLength'],
        pulumi.decodeInt,
      ),
      requireEachIncludedType: pulumi.decodeOptionalInput(
        map['requireEachIncludedType'],
        pulumi.decodeBool,
      ),
      secretStringTemplate: pulumi.decodeOptionalInput(
        map['secretStringTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}

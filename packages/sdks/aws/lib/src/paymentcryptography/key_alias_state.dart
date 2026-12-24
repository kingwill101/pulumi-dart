// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering KeyAlias resources.
class const KeyAliasState({
  /// Name of the Key Alias.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? aliasName,

  /// ARN of the key.
  final pulumi.Input<String?>? keyArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasName': ?aliasName,
      'keyArn': ?keyArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasName: pulumi.decodeOptionalInput(
        map['aliasName'],
        pulumi.decodeString,
      ),
      keyArn: pulumi.decodeOptionalInput(map['keyArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

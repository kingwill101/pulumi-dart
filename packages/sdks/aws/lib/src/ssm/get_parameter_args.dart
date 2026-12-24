// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssm_get_parameter_get_parameter_args_doc}
/// Arguments for getParameter.
/// {@endtemplate}
/// {@macro pulumi_ssm_get_parameter_get_parameter_args_doc}
class const GetParameterArgs({
  /// Name of the parameter. To query by parameter version use `name:version` (e.g., `foo:3`).
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to return decrypted `SecureString` value. Defaults to `true`.
  final pulumi.Input<bool?>? withDecryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'region': ?region,
      'withDecryption': ?withDecryption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      withDecryption: pulumi.decodeOptionalInput(
        map['withDecryption'],
        pulumi.decodeBool,
      ),
    );
  }
}

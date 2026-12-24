// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryImageBuildSecret({
  /// Environment variable source of the secret
  final pulumi.Input<String?>? env,

  /// ID of the secret. By default, secrets are mounted to /run/secrets/\n\n
  required final pulumi.Input<String> id,

  /// File source of the secret. Takes precedence over `env`
  final pulumi.Input<String?>? src,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'env': ?env, 'id': id, 'src': ?src};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      env: pulumi.decodeOptionalInput(map['env'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      src: pulumi.decodeOptionalInput(map['src'], pulumi.decodeString),
    );
  }
}

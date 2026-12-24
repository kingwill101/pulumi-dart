// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudCustomizedAcceleratorGitRepositorySshAuth({
  /// Specifies the Public SSH Key of git repository basic auth.
  final pulumi.Input<String?>? hostKey,

  /// Specifies the SSH Key algorithm of git repository basic auth.
  final pulumi.Input<String?>? hostKeyAlgorithm,

  /// Specifies the Private SSH Key of git repository basic auth.
  required final pulumi.Input<String> privateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostKey': ?hostKey,
      'hostKeyAlgorithm': ?hostKeyAlgorithm,
      'privateKey': privateKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostKey: pulumi.decodeOptionalInput(map['hostKey'], pulumi.decodeString),
      hostKeyAlgorithm: pulumi.decodeOptionalInput(
        map['hostKeyAlgorithm'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
    );
  }
}

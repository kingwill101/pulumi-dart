// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Auth setting for SSH auth.
class const AcceleratorSshSetting({
  /// The type of the auth setting.
  /// Expected value is 'SSH'.
  required final pulumi.Input<String> authType,

  /// Public SSH Key of git repository.
  final pulumi.Input<String?>? hostKey,

  /// SSH Key algorithm of git repository.
  final pulumi.Input<String?>? hostKeyAlgorithm,

  /// Private SSH Key algorithm of git repository.
  final pulumi.Input<String?>? privateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': authType,
      'hostKey': ?hostKey,
      'hostKeyAlgorithm': ?hostKeyAlgorithm,
      'privateKey': ?privateKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      hostKey: pulumi.decodeOptionalInput(map['hostKey'], pulumi.decodeString),
      hostKeyAlgorithm: pulumi.decodeOptionalInput(
        map['hostKeyAlgorithm'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
    );
  }
}

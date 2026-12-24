// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container App registry information.
class const RegistryInfo({
  /// registry secret.
  final pulumi.Input<String?>? registryPassword,

  /// registry server Url.
  final pulumi.Input<String?>? registryUrl,

  /// registry username.
  final pulumi.Input<String?>? registryUserName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryPassword': ?registryPassword,
      'registryUrl': ?registryUrl,
      'registryUserName': ?registryUserName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryPassword: pulumi.decodeOptionalInput(
        map['registryPassword'],
        pulumi.decodeString,
      ),
      registryUrl: pulumi.decodeOptionalInput(
        map['registryUrl'],
        pulumi.decodeString,
      ),
      registryUserName: pulumi.decodeOptionalInput(
        map['registryUserName'],
        pulumi.decodeString,
      ),
    );
  }
}

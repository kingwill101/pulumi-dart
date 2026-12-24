// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Object representing DeploymentType for Managed CCF.
class const DeploymentType({
  /// Source Uri containing ManagedCCF code
  final pulumi.Input<String?>? appSourceUri,

  /// Unique name for the Managed CCF.
  final pulumi.Input<dynamic>? languageRuntime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSourceUri': ?appSourceUri,
      'languageRuntime': ?languageRuntime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSourceUri: pulumi.decodeOptionalInput(
        map['appSourceUri'],
        pulumi.decodeString,
      ),
      languageRuntime: pulumi.decodeOptionalInput(
        map['languageRuntime'],
        (value) => value,
      ),
    );
  }
}

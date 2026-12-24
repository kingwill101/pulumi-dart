// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryScanConfigSecretScanConfig({
  /// Enables secret scanning for the repository.
  final pulumi.Input<bool?>? enabled,

  /// The DLP inspect template to use for secret scanning.
  final pulumi.Input<String?>? inspectTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'inspectTemplate': ?inspectTemplate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      inspectTemplate: pulumi.decodeOptionalInput(
        map['inspectTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}

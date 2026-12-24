// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Data Fusion version. This proto message stores information about certain Data Fusion version, which is used for Data Fusion version upgrade.
class const VersionResponse({
  /// Represents a list of available feature names for a given version.
  required final pulumi.Input<List<String>> availableFeatures,

  /// Whether this is currently the default version for Cloud Data Fusion
  required final pulumi.Input<bool> defaultVersion,

  /// Type represents the release availability of the version
  required final pulumi.Input<String> type,

  /// The version number of the Data Fusion instance, such as '6.0.1.0'.
  required final pulumi.Input<String> versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableFeatures': availableFeatures,
      'defaultVersion': defaultVersion,
      'type': type,
      'versionNumber': versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableFeatures: pulumi.decodeInput(
        map['availableFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultVersion: pulumi.decodeInput(
        map['defaultVersion'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      versionNumber: pulumi.decodeInput(
        map['versionNumber'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Import source related properties.
class const ImportSourcePropertiesResponse({
  /// Relative path of data directory in storage.
  final pulumi.Input<String?>? dataDirPath,

  /// Storage type of import source.
  final pulumi.Input<String?>? storageType,

  /// Uri of the import source storage.
  final pulumi.Input<String?>? storageUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDirPath': ?dataDirPath,
      'storageType': ?storageType,
      'storageUrl': ?storageUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDirPath: pulumi.decodeOptionalInput(
        map['dataDirPath'],
        pulumi.decodeString,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      storageUrl: pulumi.decodeOptionalInput(
        map['storageUrl'],
        pulumi.decodeString,
      ),
    );
  }
}

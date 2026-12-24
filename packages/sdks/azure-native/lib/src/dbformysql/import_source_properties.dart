// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Import source related properties.
class const ImportSourceProperties({
  /// Relative path of data directory in storage.
  final pulumi.Input<String?>? dataDirPath,

  /// Sas token for accessing source storage. Read and list permissions are required for sas token.
  final pulumi.Input<String?>? sasToken,

  /// Storage type of import source.
  final pulumi.Input<dynamic>? storageType,

  /// Uri of the import source storage.
  final pulumi.Input<String?>? storageUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDirPath': ?dataDirPath,
      'sasToken': ?sasToken,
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
      sasToken: pulumi.decodeOptionalInput(
        map['sasToken'],
        pulumi.decodeString,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        (value) => value,
      ),
      storageUrl: pulumi.decodeOptionalInput(
        map['storageUrl'],
        pulumi.decodeString,
      ),
    );
  }
}

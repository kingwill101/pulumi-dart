// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BigLakeConfiguration({
  /// [Required] Required and immutable. Credential reference for accessing external storage system. Normalized as project_id.location_id.connection_id.
  final pulumi.Input<String?>? connectionId,

  /// [Required] Required and immutable. Open source file format that the table data is stored in. Currently only PARQUET is supported.
  final pulumi.Input<String?>? fileFormat,

  /// [Required] Required and immutable. Fully qualified location prefix of the external folder where data is stored. Normalized to standard format: "gs:////". Starts with "gs://" rather than "/bigstore/". Ends with "/". Does not contain "*". See also BigLakeStorageMetadata on how it is used.
  final pulumi.Input<String?>? storageUri,

  /// [Required] Required and immutable. Open source file format that the table data is stored in. Currently only PARQUET is supported.
  final pulumi.Input<String?>? tableFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': ?connectionId,
      'fileFormat': ?fileFormat,
      'storageUri': ?storageUri,
      'tableFormat': ?tableFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      fileFormat: pulumi.decodeOptionalInput(
        map['fileFormat'],
        pulumi.decodeString,
      ),
      storageUri: pulumi.decodeOptionalInput(
        map['storageUri'],
        pulumi.decodeString,
      ),
      tableFormat: pulumi.decodeOptionalInput(
        map['tableFormat'],
        pulumi.decodeString,
      ),
    );
  }
}

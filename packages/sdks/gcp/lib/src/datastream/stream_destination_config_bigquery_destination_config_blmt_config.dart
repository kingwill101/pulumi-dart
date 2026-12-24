// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamDestinationConfigBigqueryDestinationConfigBlmtConfig({
  /// The Cloud Storage bucket name.
  required final pulumi.Input<String> bucket,

  /// The bigquery connection. Format: `{project}.{location}.{name}`
  required final pulumi.Input<String> connectionName,

  /// The file format.
  required final pulumi.Input<String> fileFormat,

  /// The root path inside the Cloud Storage bucket.
  final pulumi.Input<String?>? rootPath,

  /// The table format.
  required final pulumi.Input<String> tableFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'connectionName': connectionName,
      'fileFormat': fileFormat,
      'rootPath': ?rootPath,
      'tableFormat': tableFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      fileFormat: pulumi.decodeInput(map['fileFormat'], pulumi.decodeString),
      rootPath: pulumi.decodeOptionalInput(
        map['rootPath'],
        pulumi.decodeString,
      ),
      tableFormat: pulumi.decodeInput(map['tableFormat'], pulumi.decodeString),
    );
  }
}

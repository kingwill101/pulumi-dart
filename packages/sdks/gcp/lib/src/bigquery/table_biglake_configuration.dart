// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableBiglakeConfiguration({
  /// The connection specifying the credentials to be used to
  /// read and write to external storage, such as Cloud Storage. The connectionId can
  /// have the form "&lt;project\_id&gt;.&lt;location\_id&gt;.&lt;connection\_id&gt;" or
  /// projects/&lt;project\_id&gt;/locations/&lt;location\_id&gt;/connections/&lt;connection\_id&gt;".
  required final pulumi.Input<String> connectionId,

  /// The file format the table data is stored in.
  required final pulumi.Input<String> fileFormat,

  /// The fully qualified location prefix of the external folder where table data
  /// is stored. The '*' wildcard character is not allowed. The URI should be in the format "gs://bucket/path_to_table/"
  required final pulumi.Input<String> storageUri,

  /// The table format the metadata only snapshots are stored in.
  required final pulumi.Input<String> tableFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': connectionId,
      'fileFormat': fileFormat,
      'storageUri': storageUri,
      'tableFormat': tableFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      fileFormat: pulumi.decodeInput(map['fileFormat'], pulumi.decodeString),
      storageUri: pulumi.decodeInput(map['storageUri'], pulumi.decodeString),
      tableFormat: pulumi.decodeInput(map['tableFormat'], pulumi.decodeString),
    );
  }
}

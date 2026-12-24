// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssetsExportJobSignedUriDestination({
  /// The file format to export.
  /// Possible values:
  /// CSV
  /// XLSX
  required final pulumi.Input<String> fileFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileFormat': fileFormat};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileFormat: pulumi.decodeInput(map['fileFormat'], pulumi.decodeString),
    );
  }
}

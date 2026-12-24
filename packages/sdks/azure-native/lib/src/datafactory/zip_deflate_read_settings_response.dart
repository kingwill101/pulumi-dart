// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The ZipDeflate compression read settings.
class const ZipDeflateReadSettingsResponse({
  /// Preserve the zip file name as folder path. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? preserveZipFileNameAsFolder,

  /// The Compression setting type.
  /// Expected value is 'ZipDeflateReadSettings'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preserveZipFileNameAsFolder': ?preserveZipFileNameAsFolder,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preserveZipFileNameAsFolder: pulumi.decodeOptionalInput(
        map['preserveZipFileNameAsFolder'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

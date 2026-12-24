// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The TarGZip compression read settings.
class const TarGZipReadSettingsResponse({
  /// Preserve the compression file name as folder path. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? preserveCompressionFileNameAsFolder,

  /// The Compression setting type.
  /// Expected value is 'TarGZipReadSettings'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preserveCompressionFileNameAsFolder':
          ?preserveCompressionFileNameAsFolder,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preserveCompressionFileNameAsFolder: pulumi.decodeOptionalInput(
        map['preserveCompressionFileNameAsFolder'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

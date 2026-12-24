// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A database connection configuration file
class const StaticSiteDatabaseConnectionConfigurationFileOverviewResponse({
  /// The Base64 encoding of the file contents.
  required final pulumi.Input<String> contents,

  /// The name of the configuration file.
  required final pulumi.Input<String> fileName,

  /// The type of configuration file.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contents': contents,
      'fileName': fileName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contents: pulumi.decodeInput(map['contents'], pulumi.decodeString),
      fileName: pulumi.decodeInput(map['fileName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

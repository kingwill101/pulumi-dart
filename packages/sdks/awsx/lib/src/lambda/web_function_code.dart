// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebFunctionCode({
  /// Runnable application files, including dependencies. FileArchive accepts a directory or an
  /// existing archive.
  required final pulumi.Input<dynamic> archive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'archive': archive};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(archive: pulumi.decodeInput(map['archive'], (value) => value));
  }
}

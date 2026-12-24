// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemSourceFile({
  /// Specifies the file path for the filesystem source.
  required final pulumi.Input<String> file,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'file': file};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(file: pulumi.decodeInput(map['file'], pulumi.decodeString));
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesParallelLog({
  /// Indicates whether to append log data to the existing log file.
  final pulumi.Input<String?>? append,

  /// Defines the file path where channel logs will be written.
  required final pulumi.Input<String> file,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'append': ?append, 'file': file};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      append: pulumi.decodeOptionalInput(map['append'], pulumi.decodeString),
      file: pulumi.decodeInput(map['file'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file.dart';

/// `Source` is one or more `File` messages comprising a logical set of rules.
class const Source({
  /// `File` set constituting the `Source` bundle.
  required final pulumi.Input<List<File>> files,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files':
          pulumi.Input.mapInputValue<List<File>, List<Map<String, dynamic>>>(
            files,
            (value) => pulumi.Input.encodeList<File, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeObjectList(value, File.fromMap),
      ),
    );
  }
}

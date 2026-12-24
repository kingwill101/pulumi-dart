// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_response.dart';

/// `Source` is one or more `File` messages comprising a logical set of rules.
class const SourceResponse({
  /// `File` set constituting the `Source` bundle.
  required final pulumi.Input<List<FileResponse>> files,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files':
          pulumi.Input.mapInputValue<
            List<FileResponse>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<FileResponse, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, FileResponse.fromMap),
      ),
    );
  }
}

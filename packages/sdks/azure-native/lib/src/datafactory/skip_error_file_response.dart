// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Skip error file.
class const SkipErrorFileResponse({
  /// Skip if source/sink file changed by other concurrent write. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? dataInconsistency,

  /// Skip if file is deleted by other client during copy. Default is true. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? fileMissing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataInconsistency': ?dataInconsistency,
      'fileMissing': ?fileMissing,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataInconsistency: pulumi.decodeOptionalInput(
        map['dataInconsistency'],
        (value) => value,
      ),
      fileMissing: pulumi.decodeOptionalInput(
        map['fileMissing'],
        (value) => value,
      ),
    );
  }
}

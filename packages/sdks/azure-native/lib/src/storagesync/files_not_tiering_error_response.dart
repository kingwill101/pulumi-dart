// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Files not tiering error object
class const FilesNotTieringErrorResponse({
  /// Error code (HResult)
  required final pulumi.Input<int> errorCode,

  /// Count of files with this error
  required final pulumi.Input<double> fileCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'errorCode': errorCode, 'fileCount': fileCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeInt),
      fileCount: pulumi.decodeInput(map['fileCount'], pulumi.decodeNumber),
    );
  }
}

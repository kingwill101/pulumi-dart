// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the filter files to be used for data transfer.
class const FilterFileDetailsResponse({
  /// Path of the file that contains the details of all items to transfer.
  required final pulumi.Input<String> filterFilePath,

  /// Type of the filter file.
  required final pulumi.Input<String> filterFileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterFilePath': filterFilePath,
      'filterFileType': filterFileType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterFilePath: pulumi.decodeInput(
        map['filterFilePath'],
        pulumi.decodeString,
      ),
      filterFileType: pulumi.decodeInput(
        map['filterFileType'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter details to transfer Azure files
class const AzureFileFilterDetailsResponse({
  /// List of full path of the files to be transferred.
  final pulumi.Input<List<String>?>? filePathList,

  /// Prefix list of the Azure files to be transferred.
  final pulumi.Input<List<String>?>? filePrefixList,

  /// List of file shares to be transferred.
  final pulumi.Input<List<String>?>? fileShareList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filePathList': ?filePathList,
      'filePrefixList': ?filePrefixList,
      'fileShareList': ?fileShareList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePathList: pulumi.decodeOptionalInput(
        map['filePathList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filePrefixList: pulumi.decodeOptionalInput(
        map['filePrefixList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileShareList: pulumi.decodeOptionalInput(
        map['fileShareList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

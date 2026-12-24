// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualMachineRdpFileContents.
class const GetVirtualMachineRdpFileContentsResult({
  /// The contents of the .rdp file
  final String? contents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contents': ?contents};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contents: pulumi.decodeOptional(map['contents'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFileSystemProtection({
  required final pulumi.Input<String> replicationOverwrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replicationOverwrite': replicationOverwrite};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicationOverwrite: pulumi.decodeInput(
        map['replicationOverwrite'],
        pulumi.decodeString,
      ),
    );
  }
}

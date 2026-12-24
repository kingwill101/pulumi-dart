// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobTransferSpecHdfsDataSource({
  /// Root path to transfer objects. Must be an empty string or full path name that ends with a '/'. This field is treated as an object prefix. As such, it should generally not begin with a '/'.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(path: pulumi.decodeInput(map['path'], pulumi.decodeString));
  }
}

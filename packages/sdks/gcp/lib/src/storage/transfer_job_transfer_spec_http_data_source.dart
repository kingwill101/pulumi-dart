// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobTransferSpecHttpDataSource({
  /// The URL that points to the file that stores the object list entries. This file must allow public access. Currently, only URLs with HTTP and HTTPS schemes are supported.
  required final pulumi.Input<String> listUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'listUrl': listUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      listUrl: pulumi.decodeInput(map['listUrl'], pulumi.decodeString),
    );
  }
}

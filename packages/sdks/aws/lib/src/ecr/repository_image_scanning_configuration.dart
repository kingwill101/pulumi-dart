// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryImageScanningConfiguration({
  /// Indicates whether images are scanned after being pushed to the repository (true) or not scanned (false).
  required final pulumi.Input<bool> scanOnPush,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scanOnPush': scanOnPush};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scanOnPush: pulumi.decodeInput(map['scanOnPush'], pulumi.decodeBool),
    );
  }
}

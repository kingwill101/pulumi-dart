// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoryImageScanningConfiguration({
  /// Whether images are scanned after being pushed to the repository.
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

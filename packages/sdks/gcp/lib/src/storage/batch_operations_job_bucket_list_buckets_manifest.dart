// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BatchOperationsJobBucketListBucketsManifest({
  /// Specifies objects in a manifest file.
  final pulumi.Input<String?>? manifestLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'manifestLocation': ?manifestLocation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manifestLocation: pulumi.decodeOptionalInput(
        map['manifestLocation'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An instance-attached disk resource.
class const SavedDiskComputeBeta({
  /// Specifies a URL of the disk attached to the source instance.
  final pulumi.Input<String?>? sourceDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceDisk': ?sourceDisk};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceDisk: pulumi.decodeOptionalInput(
        map['sourceDisk'],
        pulumi.decodeString,
      ),
    );
  }
}

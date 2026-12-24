// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFileSystemLifecyclePolicy({
  required final pulumi.Input<String> transitionToArchive,
  required final pulumi.Input<String> transitionToIa,
  required final pulumi.Input<String> transitionToPrimaryStorageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transitionToArchive': transitionToArchive,
      'transitionToIa': transitionToIa,
      'transitionToPrimaryStorageClass': transitionToPrimaryStorageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transitionToArchive: pulumi.decodeInput(
        map['transitionToArchive'],
        pulumi.decodeString,
      ),
      transitionToIa: pulumi.decodeInput(
        map['transitionToIa'],
        pulumi.decodeString,
      ),
      transitionToPrimaryStorageClass: pulumi.decodeInput(
        map['transitionToPrimaryStorageClass'],
        pulumi.decodeString,
      ),
    );
  }
}

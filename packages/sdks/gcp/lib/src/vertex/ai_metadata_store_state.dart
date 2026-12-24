// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiMetadataStoreState({
  /// (Output)
  /// The disk utilization of the MetadataStore in bytes.
  final pulumi.Input<String?>? diskUtilizationBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskUtilizationBytes': ?diskUtilizationBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskUtilizationBytes: pulumi.decodeOptionalInput(
        map['diskUtilizationBytes'],
        pulumi.decodeString,
      ),
    );
  }
}

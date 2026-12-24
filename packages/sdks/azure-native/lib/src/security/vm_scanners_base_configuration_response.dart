// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for VM scanning
class const VmScannersBaseConfigurationResponse({
  /// Tags that indicates that a resource should not be scanned
  final pulumi.Input<Map<String, String>?>? exclusionTags,

  /// The scanning mode for the VM scan.
  final pulumi.Input<String?>? scanningMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionTags': ?exclusionTags,
      'scanningMode': ?scanningMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionTags: pulumi.decodeOptionalInput(
        map['exclusionTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scanningMode: pulumi.decodeOptionalInput(
        map['scanningMode'],
        pulumi.decodeString,
      ),
    );
  }
}

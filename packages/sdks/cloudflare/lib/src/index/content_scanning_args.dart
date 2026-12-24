// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_content_scanning_content_scanning_args_doc}
/// The set of arguments for ContentScanning.
/// {@endtemplate}
/// {@macro pulumi_index_content_scanning_content_scanning_args_doc}
class const ContentScanningArgs({
  /// The status value for Content Scanning.
  /// Available values: "enabled", "disabled".
  required final pulumi.Input<String> value,

  /// Defines an identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': value, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

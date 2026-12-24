// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual Enclave Default Settings
class EnclaveDefaultSettingsModel {
  /// Diagnostic Destination.
  final pulumi.Input<dynamic>? diagnosticDestination;

  /// Creates a new [EnclaveDefaultSettingsModel].
  /// [diagnosticDestination] Diagnostic Destination.
  new({pulumi.Input<dynamic>? diagnosticDestination})
    : diagnosticDestination =
          diagnosticDestination ?? pulumi.Input.fromValue('EnclaveOnly');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diagnosticDestination': ?diagnosticDestination};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnosticDestination: pulumi.decodeOptionalInput(
        map['diagnosticDestination'],
        (value) => value,
      ),
    );
  }
}

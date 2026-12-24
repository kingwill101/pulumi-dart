// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesTpmBackendEmulatorProfile({
  /// Specifies the name of the profile for the emulator TPM backend.
  final pulumi.Input<String?>? name,

  /// Configures whether to remove disabled profiles for the emulator TPM backend.
  final pulumi.Input<String?>? removeDisabled,

  /// Sets the source configuration for the profile of the emulator TPM backend.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'removeDisabled': ?removeDisabled,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      removeDisabled: pulumi.decodeOptionalInput(
        map['removeDisabled'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}

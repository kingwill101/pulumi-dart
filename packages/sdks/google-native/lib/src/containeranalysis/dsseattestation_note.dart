// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dssehint.dart';

class const DSSEAttestationNote({
  /// DSSEHint hints at the purpose of the attestation authority.
  final pulumi.Input<DSSEHint?>? hint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hint':
          ?pulumi.Input.mapOptionalInputValue<DSSEHint, Map<String, dynamic>>(
            hint,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hint: pulumi.decodeOptionalObjectInput(map['hint'], DSSEHint.fromMap),
    );
  }
}

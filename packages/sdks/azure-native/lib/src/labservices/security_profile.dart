// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enable_state.dart';

/// The lab security profile.
class const SecurityProfile({
  /// Whether any user or only specified users can register to a lab.
  final pulumi.Input<EnableState?>? openAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'openAccess': ?pulumi.Input.mapOptionalInputValue<EnableState, String>(
        openAccess,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      openAccess: pulumi.decodeEnumOptionalInput(
        map['openAccess'],
        EnableState.fromValue,
      ),
    );
  }
}

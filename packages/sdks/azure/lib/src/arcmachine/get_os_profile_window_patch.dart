// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOsProfileWindowPatch({
  /// Specifies the assessment mode.
  required final pulumi.Input<String> assessmentMode,

  /// Specifies the patch mode.
  required final pulumi.Input<String> patchMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentMode': assessmentMode,
      'patchMode': patchMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentMode: pulumi.decodeInput(
        map['assessmentMode'],
        pulumi.decodeString,
      ),
      patchMode: pulumi.decodeInput(map['patchMode'], pulumi.decodeString),
    );
  }
}

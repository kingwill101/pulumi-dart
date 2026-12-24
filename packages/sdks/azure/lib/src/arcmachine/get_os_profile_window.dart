// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_os_profile_window_patch.dart';

class const GetOsProfileWindow({
  /// A `patch` block as defined above.
  required final pulumi.Input<List<GetOsProfileWindowPatch>> patches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'patches':
          pulumi.Input.mapInputValue<
            List<GetOsProfileWindowPatch>,
            List<Map<String, dynamic>>
          >(
            patches,
            (value) =>
                pulumi.Input.encodeList<
                  GetOsProfileWindowPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      patches: pulumi.decodeInput(
        map['patches'],
        (value) =>
            pulumi.decodeObjectList(value, GetOsProfileWindowPatch.fromMap),
      ),
    );
  }
}

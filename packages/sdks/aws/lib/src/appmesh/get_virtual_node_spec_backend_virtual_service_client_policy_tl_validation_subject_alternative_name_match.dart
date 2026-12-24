// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNodeSpecBackendVirtualServiceClientPolicyTlValidationSubjectAlternativeNameMatch({
  /// Values sent must match the specified values exactly.
  required final pulumi.Input<List<String>> exacts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exacts': exacts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exacts: pulumi.decodeInput(
        map['exacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

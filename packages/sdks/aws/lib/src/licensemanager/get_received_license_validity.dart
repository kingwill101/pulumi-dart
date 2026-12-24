// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReceivedLicenseValidity({
  /// Start of the validity time range.
  required final pulumi.Input<String> begin,

  /// End of the validity time range.
  required final pulumi.Input<String> end,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'begin': begin, 'end': end};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      begin: pulumi.decodeInput(map['begin'], pulumi.decodeString),
      end: pulumi.decodeInput(map['end'], pulumi.decodeString),
    );
  }
}

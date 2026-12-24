// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCAARecordRecord({
  /// Extensible CAA flags, currently only 1 is implemented to set the issuer critical flag.
  required final pulumi.Input<int> flags,

  /// A property tag, options are `issue`, `issuewild`, `iodef`, and `contactemail`.
  required final pulumi.Input<String> tag,

  /// A property value such as a registrar domain.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'flags': flags, 'tag': tag, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flags: pulumi.decodeInput(map['flags'], pulumi.decodeInt),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

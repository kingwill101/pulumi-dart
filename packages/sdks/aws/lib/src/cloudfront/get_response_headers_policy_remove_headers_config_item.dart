// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResponseHeadersPolicyRemoveHeadersConfigItem({
  /// The HTTP header name.
  required final pulumi.Input<String> header,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'header': header};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(header: pulumi.decodeInput(map['header'], pulumi.decodeString));
  }
}

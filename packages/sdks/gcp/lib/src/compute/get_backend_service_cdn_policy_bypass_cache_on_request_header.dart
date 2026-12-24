// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackendServiceCdnPolicyBypassCacheOnRequestHeader({
  /// The header field name to match on when bypassing cache. Values are case-insensitive.
  required final pulumi.Input<String> headerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'headerName': headerName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
    );
  }
}

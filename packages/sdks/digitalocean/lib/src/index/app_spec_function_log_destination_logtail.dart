// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecFunctionLogDestinationLogtail({
  /// Logtail token. Stored in the Terraform state; use `tokenWo` to avoid that. One of `token` or `tokenWo` is required.
  final pulumi.Input<String?>? token,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Logtail token, as a write-only argument that is never stored in the Terraform state. Requires Terraform 1.11 or later and `tokenWoVersion`. Conflicts with `token`.
  final pulumi.Input<String?>? tokenWo,

  /// An integer version of `tokenWo`. Terraform cannot detect changes to write-only values, so change this value to send a new one.
  final pulumi.Input<int?>? tokenWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token': ?token,
      'tokenWo': ?tokenWo,
      'tokenWoVersion': ?tokenWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
      tokenWo: pulumi.decodeOptionalInput(map['tokenWo'], pulumi.decodeString),
      tokenWoVersion: pulumi.decodeOptionalInput(
        map['tokenWoVersion'],
        pulumi.decodeInt,
      ),
    );
  }
}

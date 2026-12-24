// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLogDataProtectionPolicyDocumentStatementOperationDeidentify({
  /// An empty object that configures masking.
  required final pulumi.Input<Map<String, dynamic>> maskConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maskConfig': maskConfig};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maskConfig: pulumi.decodeInput(
        map['maskConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}

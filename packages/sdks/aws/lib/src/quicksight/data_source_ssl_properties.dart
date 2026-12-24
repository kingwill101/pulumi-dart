// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceSslProperties({
  /// Whether to disable SSL.
  required final pulumi.Input<bool> disableSsl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disableSsl': disableSsl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableSsl: pulumi.decodeInput(map['disableSsl'], pulumi.decodeBool),
    );
  }
}

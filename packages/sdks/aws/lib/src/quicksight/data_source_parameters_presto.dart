// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceParametersPresto({
  /// Catalog to which to connect.
  required final pulumi.Input<String> catalog,

  /// Host to which to connect.
  required final pulumi.Input<String> host,

  /// Port to which to connect.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'catalog': catalog, 'host': host, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeInput(map['catalog'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}

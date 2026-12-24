// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceOpensearchserviceConfig({
  /// HTTP endpoint of the OpenSearch domain.
  required final pulumi.Input<String> endpoint,

  /// AWS region of the OpenSearch domain. Defaults to current region.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpoint': endpoint, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

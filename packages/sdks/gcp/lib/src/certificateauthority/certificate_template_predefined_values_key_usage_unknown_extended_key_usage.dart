// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateTemplatePredefinedValuesKeyUsageUnknownExtendedKeyUsage({
  /// Required. The parts of an OID path. The most significant parts of the path come first.
  required final pulumi.Input<List<int>> objectIdPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectIdPaths': objectIdPaths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectIdPaths: pulumi.decodeInput(
        map['objectIdPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}

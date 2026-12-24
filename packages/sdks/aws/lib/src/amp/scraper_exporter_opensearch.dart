// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScraperExporterOpensearch({
  /// ARN of the OpenSearch domain.
  required final pulumi.Input<String> domainArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domainArn': domainArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainArn: pulumi.decodeInput(map['domainArn'], pulumi.decodeString),
    );
  }
}

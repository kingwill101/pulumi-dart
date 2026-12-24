// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCatalogTargetRedshiftCatalog({
  /// ARN of the target Redshift catalog.
  required final pulumi.Input<String> catalogArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'catalogArn': catalogArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogArn: pulumi.decodeInput(map['catalogArn'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultDeploymentConfigsProductionR2Buckets({
  /// Jurisdiction of the R2 bucket.
  required final pulumi.Input<String> jurisdiction,

  /// Name of the R2 bucket.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'jurisdiction': jurisdiction, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jurisdiction: pulumi.decodeInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

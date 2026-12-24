// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectServiceCatalogProvisioningDetailsProvisioningParameter({
  /// The key that identifies a provisioning parameter.
  required final pulumi.Input<String> key,

  /// The value of the provisioning parameter.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}

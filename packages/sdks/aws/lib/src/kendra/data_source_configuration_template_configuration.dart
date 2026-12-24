// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceConfigurationTemplateConfiguration({
  /// JSON string containing a [data source template schema](https://docs.aws.amazon.com/kendra/latest/dg/ds-schemas.html).
  required final pulumi.Input<String> template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'template': template};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      template: pulumi.decodeInput(map['template'], pulumi.decodeString),
    );
  }
}

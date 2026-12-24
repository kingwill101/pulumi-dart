// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SoftwareUpdateConfigurationTargetAzureQueryTag({
  /// Specifies the name of the tag to filter.
  required final pulumi.Input<String> tag,

  /// Specifies a list of values for this tag key.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tag': tag, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

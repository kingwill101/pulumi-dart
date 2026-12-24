// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableFieldSchemaPolicyTags({
  /// A list of category resource names. For example, "projects/1/location/eu/taxonomies/2/policyTags/3". At most 1 policy tag is allowed.
  final pulumi.Input<List<String>?>? names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'names': ?names};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      names: pulumi.decodeOptionalInput(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

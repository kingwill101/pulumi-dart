// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'branch.dart';

/// Model that represents a step in the Experiment resource.
class const Step({
  /// List of branches.
  required final pulumi.Input<List<Branch>> branches,

  /// String of the step name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branches':
          pulumi.Input.mapInputValue<List<Branch>, List<Map<String, dynamic>>>(
            branches,
            (value) => pulumi.Input.encodeList<Branch, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branches: pulumi.decodeInput(
        map['branches'],
        (value) => pulumi.decodeObjectList(value, Branch.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

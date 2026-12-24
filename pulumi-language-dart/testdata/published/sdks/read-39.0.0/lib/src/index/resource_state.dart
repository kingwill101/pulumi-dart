// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Resource resources.
class const ResourceState({
  required final pulumi.Input<String> lookup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lookup': lookup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lookup: pulumi.decodeInput(map['lookup'], pulumi.decodeString),
    );
  }
}

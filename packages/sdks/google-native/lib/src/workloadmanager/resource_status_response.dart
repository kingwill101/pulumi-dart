// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message describing resource status
class const ResourceStatusResponse({
  /// Historical: Used before 2023-05-22 the new version of rule id if exists
  required final pulumi.Input<List<String>> rulesNewerVersions,

  /// State of the resource
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rulesNewerVersions': rulesNewerVersions,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rulesNewerVersions: pulumi.decodeInput(
        map['rulesNewerVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}

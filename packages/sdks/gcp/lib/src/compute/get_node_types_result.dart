// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNodeTypes.
class const GetNodeTypesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of node types available in the given zone and project.
  final List<String>? names,
  final String? project,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'names': ?names,
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}

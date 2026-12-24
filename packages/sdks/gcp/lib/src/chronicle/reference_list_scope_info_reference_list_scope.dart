// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReferenceListScopeInfoReferenceListScope({
  /// Optional. The list of scope names of the reference list. The scope names should be
  /// full resource names and should be of the format:
  /// "projects/{project}/locations/{location}/instances/{instance}/dataAccessScopes/{scope_name}".
  final pulumi.Input<List<String>?>? scopeNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scopeNames': ?scopeNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scopeNames: pulumi.decodeOptionalInput(
        map['scopeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

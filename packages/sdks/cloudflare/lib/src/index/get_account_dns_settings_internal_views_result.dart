// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountDnsSettingsInternalViewsResult({
  /// When the view was created.
  required final pulumi.Input<String> createdTime,

  /// Identifier.
  required final pulumi.Input<String> id,

  /// When the view was last modified.
  required final pulumi.Input<String> modifiedTime,

  /// The name of the view.
  required final pulumi.Input<String> name,

  /// The list of zones linked to this view.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTime': createdTime,
      'id': id,
      'modifiedTime': modifiedTime,
      'name': name,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdTime: pulumi.decodeInput(map['createdTime'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedTime: pulumi.decodeInput(
        map['modifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

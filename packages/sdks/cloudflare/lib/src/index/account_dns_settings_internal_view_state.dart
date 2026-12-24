// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccountDnsSettingsInternalView resources.
class const AccountDnsSettingsInternalViewState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// When the view was created.
  final pulumi.Input<String?>? createdTime,

  /// When the view was last modified.
  final pulumi.Input<String?>? modifiedTime,

  /// The name of the view.
  final pulumi.Input<String?>? name,

  /// The list of zones linked to this view.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdTime': ?createdTime,
      'modifiedTime': ?modifiedTime,
      'name': ?name,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      modifiedTime: pulumi.decodeOptionalInput(
        map['modifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

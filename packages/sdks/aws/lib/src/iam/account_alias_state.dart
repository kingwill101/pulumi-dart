// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccountAlias resources.
class const AccountAliasState({
  /// The account alias
  final pulumi.Input<String?>? accountAlias,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountAlias': ?accountAlias};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountAlias: pulumi.decodeOptionalInput(
        map['accountAlias'],
        pulumi.decodeString,
      ),
    );
  }
}

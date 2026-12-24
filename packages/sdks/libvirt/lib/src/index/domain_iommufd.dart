// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainIommufd({
  required final pulumi.Input<String> enabled,
  final pulumi.Input<String?>? fdGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'fdGroup': ?fdGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeString),
      fdGroup: pulumi.decodeOptionalInput(map['fdGroup'], pulumi.decodeString),
    );
  }
}

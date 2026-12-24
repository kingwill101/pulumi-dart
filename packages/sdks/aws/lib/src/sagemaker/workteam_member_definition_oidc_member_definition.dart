// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkteamMemberDefinitionOidcMemberDefinition({
  /// A list of comma separated strings that identifies user groups in your OIDC IdP. Each user group is made up of a group of private workers.
  required final pulumi.Input<List<String>> groups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groups': groups};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

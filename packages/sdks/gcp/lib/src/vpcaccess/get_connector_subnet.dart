// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectorSubnet({
  /// Name of the resource.
  ///
  /// - - -
  required final pulumi.Input<String> name,

  /// Project in which the subnet exists. If not set, this project is assumed to be the project for which the connector create request was issued.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'projectId': projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}

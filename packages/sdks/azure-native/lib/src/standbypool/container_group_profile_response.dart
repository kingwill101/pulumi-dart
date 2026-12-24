// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the ContainerGroupProfile.
class const ContainerGroupProfileResponse({
  /// Specifies container group profile id of standby container groups.
  required final pulumi.Input<String> id,

  /// Specifies revision of container group profile.
  final pulumi.Input<double?>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'revision': ?revision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeNumber,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceConnectionSharedAccessSignatureResponse({
  final pulumi.Input<String?>? sas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sas': ?sas};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sas: pulumi.decodeOptionalInput(map['sas'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SoftwareUpdateConfigurationTargetNonAzureQuery({
  /// Specifies the Log Analytics save search name.
  final pulumi.Input<String?>? functionAlias,

  /// The workspace id for Log Analytics in which the saved search in.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionAlias': ?functionAlias,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionAlias: pulumi.decodeOptionalInput(
        map['functionAlias'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigOrgConfigLocation({
  /// The ID for the folder within an organization to scan
  final pulumi.Input<String?>? folderId,

  /// The ID of an organization to scan
  final pulumi.Input<String?>? organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folderId': ?folderId,
      'organizationId': ?organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderId: pulumi.decodeOptionalInput(
        map['folderId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The location to begin a discovery scan. Denotes an organization ID or folder ID within an organization.
class const GooglePrivacyDlpV2DiscoveryStartingLocation({
  /// The ID of the Folder within an organization to scan.
  final pulumi.Input<String?>? folderId,

  /// The ID of an organization to scan.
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

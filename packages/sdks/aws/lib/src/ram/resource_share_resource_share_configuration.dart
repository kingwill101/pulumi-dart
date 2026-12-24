// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceShareResourceShareConfiguration({
  /// Whether consumer account retains access to resource share after leaving AWS organization.
  final pulumi.Input<bool?>? retainSharingOnAccountLeaveOrganization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retainSharingOnAccountLeaveOrganization':
          ?retainSharingOnAccountLeaveOrganization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retainSharingOnAccountLeaveOrganization: pulumi.decodeOptionalInput(
        map['retainSharingOnAccountLeaveOrganization'],
        pulumi.decodeBool,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GSuitePrincipal({
  /// This principal represents all users of the Google Workspace domain of the customer.
  final pulumi.Input<bool?>? gsuiteDomain,

  /// This principal references a Google Workspace group name.
  final pulumi.Input<String?>? gsuiteGroupEmail,

  /// This principal references a Google Workspace user account.
  final pulumi.Input<String?>? gsuiteUserEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gsuiteDomain': ?gsuiteDomain,
      'gsuiteGroupEmail': ?gsuiteGroupEmail,
      'gsuiteUserEmail': ?gsuiteUserEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gsuiteDomain: pulumi.decodeOptionalInput(
        map['gsuiteDomain'],
        pulumi.decodeBool,
      ),
      gsuiteGroupEmail: pulumi.decodeOptionalInput(
        map['gsuiteGroupEmail'],
        pulumi.decodeString,
      ),
      gsuiteUserEmail: pulumi.decodeOptionalInput(
        map['gsuiteUserEmail'],
        pulumi.decodeString,
      ),
    );
  }
}

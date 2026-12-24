// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A service account.
class const ServiceAccountTpuV2alpha1({
  /// Email address of the service account. If empty, default Compute service account will be used.
  final pulumi.Input<String?>? email,

  /// The list of scopes to be made available for this service account. If empty, access to all Cloud APIs will be allowed.
  final pulumi.Input<List<String>?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': ?email, 'scope': ?scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(
        map['scope'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

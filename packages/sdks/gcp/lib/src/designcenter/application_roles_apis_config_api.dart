// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationRolesApisConfigApi({
  /// API name, such as `compute.googleapis.com`.
  required final pulumi.Input<String> api,

  /// (Output)
  /// Whether Application Design Center added the API.
  final pulumi.Input<bool?>? systemProvided,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'api': api, 'systemProvided': ?systemProvided};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeInput(map['api'], pulumi.decodeString),
      systemProvided: pulumi.decodeOptionalInput(
        map['systemProvided'],
        pulumi.decodeBool,
      ),
    );
  }
}

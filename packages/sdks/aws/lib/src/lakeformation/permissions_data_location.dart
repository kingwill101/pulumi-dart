// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PermissionsDataLocation({
  /// ARN that uniquely identifies the data location resource.
  ///
  /// The following argument is optional:
  required final pulumi.Input<String> arn,

  /// Identifier for the Data Catalog where the location is registered with Lake Formation. By default, it is the account ID of the caller.
  final pulumi.Input<String?>? catalogId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'catalogId': ?catalogId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
    );
  }
}

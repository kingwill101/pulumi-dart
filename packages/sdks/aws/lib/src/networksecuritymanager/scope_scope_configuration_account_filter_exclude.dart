// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScopeScopeConfigurationAccountFilterExclude({
  /// Set of AWS account IDs.
  final pulumi.Input<List<String>?>? accountIds,

  /// Set of AWS Organizations organizational unit IDs.
  final pulumi.Input<List<String>?>? organizationalUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountIds': ?accountIds,
      'organizationalUnits': ?organizationalUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountIds: pulumi.decodeOptionalInput(
        map['accountIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationalUnits: pulumi.decodeOptionalInput(
        map['organizationalUnits'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

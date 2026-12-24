// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDomainSettingsDockerSettings({
  /// Indicates whether the domain can access Docker. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? enableDockerAccess,

  /// The list of Amazon Web Services accounts that are trusted when the domain is created in VPC-only mode.
  final pulumi.Input<List<String>?>? vpcOnlyTrustedAccounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableDockerAccess': ?enableDockerAccess,
      'vpcOnlyTrustedAccounts': ?vpcOnlyTrustedAccounts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableDockerAccess: pulumi.decodeOptionalInput(
        map['enableDockerAccess'],
        pulumi.decodeString,
      ),
      vpcOnlyTrustedAccounts: pulumi.decodeOptionalInput(
        map['vpcOnlyTrustedAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

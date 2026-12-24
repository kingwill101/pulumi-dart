// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationConfigurationDatasourcesS3Logs({
  /// Set to `true` if you want S3 data event logs to be automatically enabled for new members of the organization. Default: `false`
  required final pulumi.Input<bool> autoEnable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoEnable': autoEnable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoEnable: pulumi.decodeInput(map['autoEnable'], pulumi.decodeBool),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceParametersServiceNow({
  /// Base URL of the ServiceNow instance's site to which to connect.
  required final pulumi.Input<String> siteBaseUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'siteBaseUrl': siteBaseUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      siteBaseUrl: pulumi.decodeInput(map['siteBaseUrl'], pulumi.decodeString),
    );
  }
}

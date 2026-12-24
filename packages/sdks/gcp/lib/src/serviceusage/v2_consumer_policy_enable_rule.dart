// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2ConsumerPolicyEnableRule({
  /// List of service catalog names to be enabled in the format of catalogs/&lt;catalog_name&gt;, for example catalogs/default-cloud-services.
  final pulumi.Input<List<String>?>? catalogs,

  /// List of service names to be enabled in the format of services/&lt;service_name&gt;
  final pulumi.Input<List<String>?>? services,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'catalogs': ?catalogs, 'services': ?services};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogs: pulumi.decodeOptionalInput(
        map['catalogs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

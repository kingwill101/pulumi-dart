// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceIntegrationOpsCenter({
  /// Specifies if DevOps Guru is enabled to create an AWS Systems Manager OpsItem for each created insight. Valid values are `DISABLED` and `ENABLED`.
  final pulumi.Input<String?>? optInStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'optInStatus': ?optInStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optInStatus: pulumi.decodeOptionalInput(
        map['optInStatus'],
        pulumi.decodeString,
      ),
    );
  }
}

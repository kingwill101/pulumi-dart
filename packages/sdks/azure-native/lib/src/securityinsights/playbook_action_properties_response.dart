// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlaybookActionPropertiesResponse({
  /// The resource id of the playbook resource.
  required final pulumi.Input<String> logicAppResourceId,

  /// The tenant id of the playbook resource.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logicAppResourceId': logicAppResourceId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logicAppResourceId: pulumi.decodeInput(
        map['logicAppResourceId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}

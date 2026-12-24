// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitorIdentity({
  /// The Principal ID for the Service Principal associated with the Identity of this Datadog Monitor.
  final pulumi.Input<String?>? principalId,

  /// The Tenant ID for the Service Principal associated with the Identity of this Datadog Monitor.
  final pulumi.Input<String?>? tenantId,

  /// Specifies the identity type of the Datadog Monitor. At this time the only allowed value is `SystemAssigned`.
  ///
  /// &gt; **Note:** The assigned `principalId` and `tenantId` can be retrieved after the identity `type` has been set to `SystemAssigned` and the Datadog Monitor has been created. More details are available below.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': ?principalId,
      'tenantId': ?tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

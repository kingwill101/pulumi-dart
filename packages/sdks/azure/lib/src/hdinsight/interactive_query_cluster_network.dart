// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterNetwork({
  /// The direction of the resource provider connection. Possible values include `Inbound` or `Outbound`. Defaults to `Inbound`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** To enabled the private link the `connectionDirection` must be set to `Outbound`.
  final pulumi.Input<String?>? connectionDirection,

  /// Is the private link enabled? Possible values include `true` or `false`. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? privateLinkEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionDirection': ?connectionDirection,
      'privateLinkEnabled': ?privateLinkEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionDirection: pulumi.decodeOptionalInput(
        map['connectionDirection'],
        pulumi.decodeString,
      ),
      privateLinkEnabled: pulumi.decodeOptionalInput(
        map['privateLinkEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

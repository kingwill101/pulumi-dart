// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_group_info.dart';

/// The kafka rest proxy configuration which contains AAD security group information.
class const KafkaRestProperties({
  /// The information of AAD security group.
  final pulumi.Input<ClientGroupInfo?>? clientGroupInfo,

  /// The configurations that need to be overriden.
  final pulumi.Input<Map<String, String>?>? configurationOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientGroupInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClientGroupInfo,
            Map<String, dynamic>
          >(clientGroupInfo, (value) => value.toMap()),
      'configurationOverride': ?configurationOverride,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientGroupInfo: pulumi.decodeOptionalObjectInput(
        map['clientGroupInfo'],
        ClientGroupInfo.fromMap,
      ),
      configurationOverride: pulumi.decodeOptionalInput(
        map['configurationOverride'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

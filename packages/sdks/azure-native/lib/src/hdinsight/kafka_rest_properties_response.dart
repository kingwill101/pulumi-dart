// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_group_info_response.dart';

/// The kafka rest proxy configuration which contains AAD security group information.
class const KafkaRestPropertiesResponse({
  /// The information of AAD security group.
  final pulumi.Input<ClientGroupInfoResponse?>? clientGroupInfo,

  /// The configurations that need to be overriden.
  final pulumi.Input<Map<String, String>?>? configurationOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientGroupInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ClientGroupInfoResponse,
            Map<String, dynamic>
          >(clientGroupInfo, (value) => value.toMap()),
      'configurationOverride': ?configurationOverride,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientGroupInfo: pulumi.decodeOptionalObjectInput(
        map['clientGroupInfo'],
        ClientGroupInfoResponse.fromMap,
      ),
      configurationOverride: pulumi.decodeOptionalInput(
        map['configurationOverride'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

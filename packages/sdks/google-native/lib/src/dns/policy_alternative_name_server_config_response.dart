// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_alternative_name_server_config_target_name_server_response.dart';

class const PolicyAlternativeNameServerConfigResponse({
  required final pulumi.Input<String> kind,

  /// Sets an alternative name server for the associated networks. When specified, all DNS queries are forwarded to a name server that you choose. Names such as .internal are not available when an alternative name server is specified.
  required final pulumi.Input<
    List<PolicyAlternativeNameServerConfigTargetNameServerResponse>
  >
  targetNameServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'targetNameServers':
          pulumi.Input.mapInputValue<
            List<PolicyAlternativeNameServerConfigTargetNameServerResponse>,
            List<Map<String, dynamic>>
          >(
            targetNameServers,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyAlternativeNameServerConfigTargetNameServerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      targetNameServers: pulumi.decodeInput(
        map['targetNameServers'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyAlternativeNameServerConfigTargetNameServerResponse.fromMap,
        ),
      ),
    );
  }
}

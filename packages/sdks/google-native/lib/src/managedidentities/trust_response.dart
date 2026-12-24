// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a relationship between two domains. This allows a controller in one domain to authenticate a user in another domain. If the trust is being changed, it will be placed into the UPDATING state, which indicates that the resource is being reconciled. At this point, Get will reflect an intermediate state.
class const TrustResponse({
  /// The time the instance was created.
  required final pulumi.Input<String> createTime,

  /// The last heartbeat time when the trust was known to be connected.
  required final pulumi.Input<String> lastTrustHeartbeatTime,

  /// Optional. The trust authentication type, which decides whether the trusted side has forest/domain wide access or selective access to an approved set of resources.
  required final pulumi.Input<bool> selectiveAuthentication,

  /// The current state of the trust.
  required final pulumi.Input<String> state,

  /// Additional information about the current state of the trust, if available.
  required final pulumi.Input<String> stateDescription,

  /// The target DNS server IP addresses which can resolve the remote domain involved in the trust.
  required final pulumi.Input<List<String>> targetDnsIpAddresses,

  /// The fully qualified target domain name which will be in trust with the current domain.
  required final pulumi.Input<String> targetDomainName,

  /// The trust direction, which decides if the current domain is trusted, trusting, or both.
  required final pulumi.Input<String> trustDirection,

  /// The trust secret used for the handshake with the target domain. This will not be stored.
  required final pulumi.Input<String> trustHandshakeSecret,

  /// The type of trust represented by the trust resource.
  required final pulumi.Input<String> trustType,

  /// The last update time.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'lastTrustHeartbeatTime': lastTrustHeartbeatTime,
      'selectiveAuthentication': selectiveAuthentication,
      'state': state,
      'stateDescription': stateDescription,
      'targetDnsIpAddresses': targetDnsIpAddresses,
      'targetDomainName': targetDomainName,
      'trustDirection': trustDirection,
      'trustHandshakeSecret': trustHandshakeSecret,
      'trustType': trustType,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      lastTrustHeartbeatTime: pulumi.decodeInput(
        map['lastTrustHeartbeatTime'],
        pulumi.decodeString,
      ),
      selectiveAuthentication: pulumi.decodeInput(
        map['selectiveAuthentication'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateDescription: pulumi.decodeInput(
        map['stateDescription'],
        pulumi.decodeString,
      ),
      targetDnsIpAddresses: pulumi.decodeInput(
        map['targetDnsIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetDomainName: pulumi.decodeInput(
        map['targetDomainName'],
        pulumi.decodeString,
      ),
      trustDirection: pulumi.decodeInput(
        map['trustDirection'],
        pulumi.decodeString,
      ),
      trustHandshakeSecret: pulumi.decodeInput(
        map['trustHandshakeSecret'],
        pulumi.decodeString,
      ),
      trustType: pulumi.decodeInput(map['trustType'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}

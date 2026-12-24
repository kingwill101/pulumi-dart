// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a relationship between two domains which makes it possible for users in one domain to be authenticated by a dc in another domain. Refer https://docs.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/cc731335(v%3dws.10) If the trust is being changed, it will be placed into the UPDATING state, which indicates that the resource is being reconciled. At this point, Get will reflect an intermediate state.
class const TrustResponseManagedidentitiesV1alpha1({
  /// The time the instance was created.
  required final pulumi.Input<String> createTime,

  /// The last heartbeat time when the trust was known to be connected.
  required final pulumi.Input<String> lastKnownTrustConnectedHeartbeatTime,

  /// The trust authentication type which decides whether the trusted side has forest/domain wide access or selective access to approved set of resources.
  required final pulumi.Input<bool> selectiveAuthentication,

  /// The current state of this trust.
  required final pulumi.Input<String> state,

  /// Additional information about the current state of this trust, if available.
  required final pulumi.Input<String> stateDescription,

  /// The target dns server ip addresses which can resolve the remote domain involved in trust.
  required final pulumi.Input<List<String>> targetDnsIpAddresses,

  /// The fully qualified target domain name which will be in trust with current domain.
  required final pulumi.Input<String> targetDomainName,

  /// The trust direction decides the current domain is trusted, trusting or both.
  required final pulumi.Input<String> trustDirection,

  /// Input only, and will not be stored. The trust secret used for handshake with target domain.
  required final pulumi.Input<String> trustHandshakeSecret,

  /// The type of trust represented by the trust resource.
  required final pulumi.Input<String> trustType,

  /// Last update time.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'lastKnownTrustConnectedHeartbeatTime':
          lastKnownTrustConnectedHeartbeatTime,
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
      lastKnownTrustConnectedHeartbeatTime: pulumi.decodeInput(
        map['lastKnownTrustConnectedHeartbeatTime'],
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

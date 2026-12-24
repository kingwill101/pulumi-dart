// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Compute Engine instance.
class const InstanceInfoResponseNetworkmanagementV1beta1({
  /// Name of a Compute Engine instance.
  required final pulumi.Input<String> displayName,

  /// External IP address of the network interface.
  required final pulumi.Input<String> externalIp,

  /// Name of the network interface of a Compute Engine instance.
  required final pulumi.Input<String> interface,

  /// Internal IP address of the network interface.
  required final pulumi.Input<String> internalIp,

  /// Network tags configured on the instance.
  required final pulumi.Input<List<String>> networkTags,

  /// URI of a Compute Engine network.
  required final pulumi.Input<String> networkUri,

  /// Service account authorized for the instance.
  required final pulumi.Input<String> serviceAccount,

  /// URI of a Compute Engine instance.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'externalIp': externalIp,
      'interface': interface,
      'internalIp': internalIp,
      'networkTags': networkTags,
      'networkUri': networkUri,
      'serviceAccount': serviceAccount,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      externalIp: pulumi.decodeInput(map['externalIp'], pulumi.decodeString),
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
      internalIp: pulumi.decodeInput(map['internalIp'], pulumi.decodeString),
      networkTags: pulumi.decodeInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkUri: pulumi.decodeInput(map['networkUri'], pulumi.decodeString),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}

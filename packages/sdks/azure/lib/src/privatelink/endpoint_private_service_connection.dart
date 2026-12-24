// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointPrivateServiceConnection({
  /// Does the Private Endpoint require Manual Approval from the remote resource owner? Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** If you are trying to connect the Private Endpoint to a remote resource without having the correct RBAC permissions on the remote resource set this value to `true`.
  required final pulumi.Input<bool> isManualConnection,

  /// Specifies the Name of the Private Service Connection. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// The Service Alias of the Private Link Enabled Remote Resource which this Private Endpoint should be connected to. One of `privateConnectionResourceId` or `privateConnectionResourceAlias` must be specified. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateConnectionResourceAlias,

  /// The ID of the Private Link Enabled Remote Resource which this Private Endpoint should be connected to. One of `privateConnectionResourceId` or `privateConnectionResourceAlias` must be specified. Changing this forces a new resource to be created. For a web app or function app slot, the parent web app should be used in this field instead of a reference to the slot itself.
  final pulumi.Input<String?>? privateConnectionResourceId,

  /// The private IP address associated with the private endpoint, note that you will have a private IP address assigned to the private endpoint even if the connection request was `Rejected`.
  final pulumi.Input<String?>? privateIpAddress,

  /// A message passed to the owner of the remote resource when the private endpoint attempts to establish the connection to the remote resource. The provider allows a maximum request message length of `140` characters, however the request message maximum length is dependent on the service the private endpoint is connected to. Only valid if `isManualConnection` is set to `true`.
  ///
  /// &gt; **Note:** When connected to an SQL resource the `requestMessage` maximum length is `128`.
  final pulumi.Input<String?>? requestMessage,

  /// A list of subresource names which the Private Endpoint is able to connect to. `subresourceNames` corresponds to `groupId`. Possible values are detailed in the product [documentation](https://docs.microsoft.com/azure/private-link/private-endpoint-overview#private-link-resource) in the `Subresources` column. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Some resource types (such as Storage Account) only support 1 subresource per private endpoint.
  ///
  /// &gt; **Note:** For most Private Links one or more `subresourceNames` will need to be specified, please see the linked documentation for details.
  final pulumi.Input<List<String>?>? subresourceNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isManualConnection': isManualConnection,
      'name': name,
      'privateConnectionResourceAlias': ?privateConnectionResourceAlias,
      'privateConnectionResourceId': ?privateConnectionResourceId,
      'privateIpAddress': ?privateIpAddress,
      'requestMessage': ?requestMessage,
      'subresourceNames': ?subresourceNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isManualConnection: pulumi.decodeInput(
        map['isManualConnection'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateConnectionResourceAlias: pulumi.decodeOptionalInput(
        map['privateConnectionResourceAlias'],
        pulumi.decodeString,
      ),
      privateConnectionResourceId: pulumi.decodeOptionalInput(
        map['privateConnectionResourceId'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeOptionalInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
      subresourceNames: pulumi.decodeOptionalInput(
        map['subresourceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

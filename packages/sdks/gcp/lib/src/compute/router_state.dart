// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_bgp.dart';
import 'router_md5_authentication_keys.dart';
import 'router_params.dart';

/// Input properties used for looking up and filtering Router resources.
class const RouterState({
  /// BGP information specific to this router.
  /// Structure is documented below.
  final pulumi.Input<RouterBgp?>? bgp,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource.
  final pulumi.Input<String?>? description,

  /// Indicates if a router is dedicated for use with encrypted VLAN
  /// attachments (interconnectAttachments).
  final pulumi.Input<bool?>? encryptedInterconnectRouter,

  /// (Optional, Deprecated)
  /// Keys used for MD5 authentication.
  /// Structure is documented below.
  ///
  /// &gt; **Warning:** `md5AuthenticationKeys` is deprecated and will be removed in a future major release. It has no effect; use the `md5AuthenticationKey` block of `gcp.compute.RouterPeer` to configure MD5 authentication for a BGP peer instead.
  final pulumi.Input<RouterMd5AuthenticationKeys?>? md5AuthenticationKeys,

  /// Name of the resource. The name must be 1-63 characters long, and
  /// comply with RFC1035. Specifically, the name must be 1-63 characters
  /// long and match the regular expression `a-z?`
  /// which means the first character must be a lowercase letter, and all
  /// following characters must be a dash, lowercase letter, or digit,
  /// except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// A URI of an NCC Gateway spoke
  final pulumi.Input<String?>? nccGateway,

  /// A reference to the network to which this router belongs.
  final pulumi.Input<String?>? network,

  /// Additional params passed with the request, but not persisted as part of resource payload
  /// Structure is documented below.
  final pulumi.Input<RouterParams?>? params,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Region where the router resides.
  final pulumi.Input<String?>? region,

  /// The unique identifier number for the resource. This identifier is defined by the server.
  final pulumi.Input<int?>? routerId,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgp':
          ?pulumi.Input.mapOptionalInputValue<RouterBgp, Map<String, dynamic>>(
            bgp,
            (value) => value.toMap(),
          ),
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'encryptedInterconnectRouter': ?encryptedInterconnectRouter,
      'md5AuthenticationKeys':
          ?pulumi.Input.mapOptionalInputValue<
            RouterMd5AuthenticationKeys,
            Map<String, dynamic>
          >(md5AuthenticationKeys, (value) => value.toMap()),
      'name': ?name,
      'nccGateway': ?nccGateway,
      'network': ?network,
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            RouterParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'project': ?project,
      'region': ?region,
      'routerId': ?routerId,
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgp: pulumi.decodeOptionalObjectInput(map['bgp'], RouterBgp.fromMap),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedInterconnectRouter: pulumi.decodeOptionalInput(
        map['encryptedInterconnectRouter'],
        pulumi.decodeBool,
      ),
      md5AuthenticationKeys: pulumi.decodeOptionalObjectInput(
        map['md5AuthenticationKeys'],
        RouterMd5AuthenticationKeys.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nccGateway: pulumi.decodeOptionalInput(
        map['nccGateway'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        RouterParams.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routerId: pulumi.decodeOptionalInput(map['routerId'], pulumi.decodeInt),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
    );
  }
}

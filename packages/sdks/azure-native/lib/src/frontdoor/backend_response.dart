// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Backend address of a frontDoor load balancer.
class const BackendResponse({
  /// Location of the backend (IP address or FQDN)
  final pulumi.Input<String?>? address,

  /// The value to use as the host header sent to the backend. If blank or unspecified, this defaults to the incoming host.
  final pulumi.Input<String?>? backendHostHeader,

  /// Whether to enable use of this backend. Permitted values are 'Enabled' or 'Disabled'
  final pulumi.Input<String?>? enabledState,

  /// The HTTP TCP port number. Must be between 1 and 65535.
  final pulumi.Input<int?>? httpPort,

  /// The HTTPS TCP port number. Must be between 1 and 65535.
  final pulumi.Input<int?>? httpsPort,

  /// Priority to use for load balancing. Higher priorities will not be used for load balancing if any lower priority backend is healthy.
  final pulumi.Input<int?>? priority,

  /// The Approval status for the connection to the Private Link
  required final pulumi.Input<String> privateEndpointStatus,

  /// The Alias of the Private Link resource. Populating this optional field indicates that this backend is 'Private'
  final pulumi.Input<String?>? privateLinkAlias,

  /// A custom message to be included in the approval request to connect to the Private Link
  final pulumi.Input<String?>? privateLinkApprovalMessage,

  /// The location of the Private Link resource. Required only if 'privateLinkResourceId' is populated
  final pulumi.Input<String?>? privateLinkLocation,

  /// The Resource Id of the Private Link resource. Populating this optional field indicates that this backend is 'Private'
  final pulumi.Input<String?>? privateLinkResourceId,

  /// Weight of this endpoint for load balancing purposes.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'backendHostHeader': ?backendHostHeader,
      'enabledState': ?enabledState,
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'priority': ?priority,
      'privateEndpointStatus': privateEndpointStatus,
      'privateLinkAlias': ?privateLinkAlias,
      'privateLinkApprovalMessage': ?privateLinkApprovalMessage,
      'privateLinkLocation': ?privateLinkLocation,
      'privateLinkResourceId': ?privateLinkResourceId,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      backendHostHeader: pulumi.decodeOptionalInput(
        map['backendHostHeader'],
        pulumi.decodeString,
      ),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        pulumi.decodeString,
      ),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptionalInput(map['httpsPort'], pulumi.decodeInt),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      privateEndpointStatus: pulumi.decodeInput(
        map['privateEndpointStatus'],
        pulumi.decodeString,
      ),
      privateLinkAlias: pulumi.decodeOptionalInput(
        map['privateLinkAlias'],
        pulumi.decodeString,
      ),
      privateLinkApprovalMessage: pulumi.decodeOptionalInput(
        map['privateLinkApprovalMessage'],
        pulumi.decodeString,
      ),
      privateLinkLocation: pulumi.decodeOptionalInput(
        map['privateLinkLocation'],
        pulumi.decodeString,
      ),
      privateLinkResourceId: pulumi.decodeOptionalInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
